import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/core/widgets/empty_state_view.dart';
import 'package:masamea/features/profile/data/weight_repository.dart';

class WeightJournalScreen extends ConsumerWidget {
  const WeightJournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(weightLogsStreamProvider);
    final prefs = ref.watch(userPreferencesProvider).asData?.value;

    return Scaffold(
      appBar: AppBar(title: const Text('Jurnal de greutate')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddWeightDialog(context, ref, prefs?.weightKg),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Cântărire'),
      ),
      body: logsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Eroare: $e')),
        data: (logs) {
          if (logs.isEmpty) {
            return EmptyStateView(
              icon: Icons.monitor_weight_outlined,
              title: 'Nicio cântărire salvată încă',
              subtitle:
                  'Introdu greutatea săptămânal ca să urmărești progresul. Dacă greutatea se schimbă cu peste 2 kg, îți propunem recalcularea caloriilor și macro-urilor.',
              actionLabel: 'Adaugă prima cântărire',
              onAction: () =>
                  _showAddWeightDialog(context, ref, prefs?.weightKg),
            );
          }

          final latest = logs.last;
          final first = logs.first;
          final totalDiff = latest.weightKg - first.weightKg;
          final profileWeight = prefs?.weightKg ?? latest.weightKg;
          final deltaFromProfile = latest.weightKg - profileWeight;
          final needsRecalc = deltaFromProfile.abs() >= 2.0;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            children: [
              if (needsRecalc)
                Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  color: AppColors.secondary.withValues(alpha: 0.14),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.auto_fix_high_rounded,
                              color: AppColors.secondary,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Greutatea s-a schimbat cu ${deltaFromProfile > 0 ? '+' : ''}${deltaFromProfile.toStringAsFixed(1)} kg față de profil (${profileWeight.toStringAsFixed(1)} kg)',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Îți recomandăm să actualizezi profilul și să recalculezi țintele zilnice de calorii și proteine.',
                          style: TextStyle(fontSize: 13),
                        ),
                        const SizedBox(height: 10),
                        FilledButton.icon(
                          onPressed: () async {
                            HapticFeedback.mediumImpact();
                            final targets = await ref
                                .read(weightRepositoryProvider)
                                .applyNewWeightAndRecalculate(
                                  latest.weightKg,
                                  newBodyFat: latest.bodyFatPercent,
                                );
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Ținte recalculate: ${targets.targetKcal} kcal • ${targets.proteinGrams}g proteine/zi!',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.refresh_rounded, size: 18),
                          label: const Text('Recalculează țintele acum'),
                        ),
                      ],
                    ),
                  ),
                ),
              // Card statistici + grafic evoluție
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Greutate curentă',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              Text(
                                '${latest.weightKg.toStringAsFixed(1)} kg',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary,
                                    ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          if (logs.length >= 2)
                            Chip(
                              label: Text(
                                '${totalDiff >= 0 ? '+' : ''}${totalDiff.toStringAsFixed(1)} kg total',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 160,
                        width: double.infinity,
                        child: CustomPaint(
                          painter: _WeightChartPainter(
                            logs: logs,
                            lineColor: AppColors.primary,
                            labelColor: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Istoric cântăriri (${logs.length})',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              ...logs.reversed.map((entry) {
                final dateStr =
                    DateFormat('d MMM yyyy', 'ro_RO').format(entry.date);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                            AppColors.primary.withValues(alpha: 0.14),
                        foregroundColor: AppColors.primary,
                        child: const Icon(
                          Icons.monitor_weight_outlined,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        '${entry.weightKg.toStringAsFixed(1)} kg'
                        '${entry.bodyFatPercent != null ? ' • ${entry.bodyFatPercent!.toStringAsFixed(1)}% grăsime' : ''}',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        entry.notes != null
                            ? '$dateStr • ${entry.notes}'
                            : dateStr,
                      ),
                      trailing: IconButton(
                        tooltip: 'Șterge',
                        icon: const Icon(Icons.delete_outline_rounded, size: 20),
                        onPressed: () => ref
                            .read(weightRepositoryProvider)
                            .deleteEntry(entry.id),
                      ),
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showAddWeightDialog(
    BuildContext context,
    WidgetRef ref,
    double? initialWeight,
  ) async {
    final weightCtrl = TextEditingController(
      text: initialWeight != null ? initialWeight.toStringAsFixed(1) : '',
    );
    final bfCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    var selectedDate = DateTime.now();

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Adaugă cântărire'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: weightCtrl,
                  autofocus: true,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Greutate *',
                    suffixText: 'kg',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: bfCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: '% grăsime (opțional)',
                    suffixText: '%',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: notesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Notiță (opțional)',
                    hintText: 'Ex: dimineața pe stomacul gol',
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      'Data: ${DateFormat('d MMM yyyy', 'ro_RO').format(selectedDate)}',
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate: selectedDate,
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now().add(const Duration(days: 1)),
                        );
                        if (picked != null) {
                          setState(() => selectedDate = picked);
                        }
                      },
                      child: const Text('Schimbă'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Anulează'),
            ),
            FilledButton(
              onPressed: () async {
                final w = double.tryParse(
                  weightCtrl.text.trim().replaceAll(',', '.'),
                );
                if (w == null || w < 35 || w > 250) return;
                final bf = double.tryParse(
                  bfCtrl.text.trim().replaceAll(',', '.'),
                );
                await ref.read(weightRepositoryProvider).addEntry(
                      date: selectedDate,
                      weightKg: w,
                      bodyFatPercent:
                          bf != null && bf >= 4 && bf <= 60 ? bf : null,
                      notes: notesCtrl.text,
                    );
                HapticFeedback.lightImpact();
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Salvează'),
            ),
          ],
        ),
      ),
    );

    weightCtrl.dispose();
    bfCtrl.dispose();
    notesCtrl.dispose();
  }
}

class _WeightChartPainter extends CustomPainter {
  _WeightChartPainter({
    required this.logs,
    required this.lineColor,
    required this.labelColor,
  });

  final List<WeightLog> logs;
  final Color lineColor;
  final Color labelColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (logs.isEmpty) return;

    const padLeft = 38.0;
    const padRight = 14.0;
    const padTop = 14.0;
    const padBottom = 22.0;
    final chartW = size.width - padLeft - padRight;
    final chartH = size.height - padTop - padBottom;
    if (chartW <= 0 || chartH <= 0) return;

    final weights = logs.map((e) => e.weightKg).toList();
    var minW = weights.reduce(min);
    var maxW = weights.reduce(max);
    if ((maxW - minW).abs() < 1.0) {
      minW -= 1.0;
      maxW += 1.0;
    } else {
      minW -= 0.5;
      maxW += 0.5;
    }

    // Linii orizontale ghidaj + etichete kg
    final gridPaint = Paint()
      ..color = labelColor.withValues(alpha: 0.16)
      ..strokeWidth = 1;

    for (var i = 0; i <= 2; i++) {
      final frac = i / 2.0;
      final y = padTop + chartH * frac;
      canvas.drawLine(
        Offset(padLeft, y),
        Offset(size.width - padRight, y),
        gridPaint,
      );
      final wVal = maxW - (maxW - minW) * frac;
      final tp = TextPainter(
        text: TextSpan(
          text: wVal.toStringAsFixed(1),
          style: TextStyle(color: labelColor, fontSize: 10.5),
        ),
        textDirection: ui.TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(2, y - tp.height / 2));
    }

    // Calculează punctele
    final points = <Offset>[];
    for (var i = 0; i < logs.length; i++) {
      final xFrac = logs.length == 1 ? 0.5 : i / (logs.length - 1);
      final yFrac = (maxW - logs[i].weightKg) / (maxW - minW);
      points.add(Offset(padLeft + chartW * xFrac, padTop + chartH * yFrac));
    }

    // Zonă subtilă sub linie
    if (points.length >= 2) {
      final fillPath = Path()..moveTo(points.first.dx, padTop + chartH);
      for (final p in points) {
        fillPath.lineTo(p.dx, p.dy);
      }
      fillPath.lineTo(points.last.dx, padTop + chartH);
      fillPath.close();
      canvas.drawPath(
        fillPath,
        Paint()..color = lineColor.withValues(alpha: 0.12),
      );

      final strokePath = Path()..moveTo(points.first.dx, points.first.dy);
      for (var i = 1; i < points.length; i++) {
        strokePath.lineTo(points[i].dx, points[i].dy);
      }
      canvas.drawPath(
        strokePath,
        Paint()
          ..color = lineColor
          ..strokeWidth = 2.6
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    // Puncte
    final dotPaint = Paint()..color = lineColor;
    for (final p in points) {
      canvas.drawCircle(p, 4.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _WeightChartPainter oldDelegate) =>
      oldDelegate.logs != logs || oldDelegate.lineColor != lineColor;
}
