import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/features/recipes/providers/recipes_providers.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class CookModeScreen extends ConsumerStatefulWidget {
  const CookModeScreen({
    super.key,
    required this.recipeId,
    required this.servings,
  });

  final String recipeId;
  final int servings;

  @override
  ConsumerState<CookModeScreen> createState() => _CookModeScreenState();
}

class _CookModeScreenState extends ConsumerState<CookModeScreen> {
  final _pageController = PageController();
  int _currentStep = 0;
  final Set<int> _checkedIngredientIds = {};

  // Cronometre active pe indexul pasului
  final Map<int, int> _remainingSeconds = {};
  final Map<int, bool> _runningTimers = {};
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _enableWakelock();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _onTick());
  }

  Future<void> _enableWakelock() async {
    try {
      await WakelockPlus.enable();
    } catch (_) {}
  }

  Future<void> _disableWakelock() async {
    try {
      await WakelockPlus.disable();
    } catch (_) {}
  }

  void _onTick() {
    var changed = false;
    final finishedSteps = <int>[];
    for (final entry in _runningTimers.entries.toList()) {
      if (!entry.value) continue;
      final stepIdx = entry.key;
      final current = _remainingSeconds[stepIdx] ?? 0;
      if (current > 1) {
        _remainingSeconds[stepIdx] = current - 1;
        changed = true;
      } else {
        _remainingSeconds[stepIdx] = 0;
        _runningTimers[stepIdx] = false;
        finishedSteps.add(stepIdx);
        changed = true;
      }
    }
    if (changed && mounted) {
      setState(() {});
      for (final idx in finishedSteps) {
        HapticFeedback.heavyImpact();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppColors.secondary,
            content: Text('⏰ Cronometrul pentru pasul ${idx + 1} a expirat!'),
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _pageController.dispose();
    _disableWakelock();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recipeAsync = ref.watch(recipeByIdStreamProvider(widget.recipeId));
    final ingsAsync =
        ref.watch(recipeIngredientsStreamProvider(widget.recipeId));

    return recipeAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(body: Center(child: Text('Eroare: $e'))),
      data: (recipe) {
        if (recipe == null) {
          return const Scaffold(
            body: Center(child: Text('Rețeta nu a fost găsită.')),
          );
        }

        final steps = recipe.steps.isEmpty
            ? const [RecipeStepModel(text: 'Această rețetă nu are pași definiți.')]
            : recipe.steps;
        final isLast = _currentStep == steps.length - 1;
        final theme = Theme.of(context);
        final scale = widget.servings /
            (recipe.defaultServings > 0 ? recipe.defaultServings : 1);

        return Scaffold(
          appBar: AppBar(
            title: Text(
              recipe.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            actions: [
              TextButton.icon(
                onPressed: () => _showIngredientsSheet(
                  context,
                  ingsAsync.asData?.value ?? const [],
                  scale,
                ),
                icon: const Icon(Icons.checklist_rounded),
                label: Text(
                  'Ingrediente (${_checkedIngredientIds.length}/${ingsAsync.asData?.value.length ?? 0})',
                ),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(6),
              child: LinearProgressIndicator(
                value: (_currentStep + 1) / steps.length,
                minHeight: 6,
              ),
            ),
          ),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary
                              .withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Pasul ${_currentStep + 1} din ${steps.length}',
                          style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Icon(
                            Icons.lightbulb_outline_rounded,
                            size: 16,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Ecran aprins',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: steps.length,
                    onPageChanged: (idx) {
                      HapticFeedback.selectionClick();
                      setState(() => _currentStep = idx);
                    },
                    itemBuilder: (context, idx) {
                      final step = steps[idx];
                      final defaultSec = step.timerSeconds ?? 0;
                      final hasTimer =
                          defaultSec > 0 || _remainingSeconds.containsKey(idx);
                      final remaining = _remainingSeconds[idx] ?? defaultSec;
                      final running = _runningTimers[idx] ?? false;

                      return Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              step.text,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontSize: 25,
                                height: 1.45,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 32),
                            if (hasTimer)
                              _TimerCard(
                                remainingSeconds: remaining,
                                running: running,
                                onToggle: () {
                                  HapticFeedback.mediumImpact();
                                  setState(() {
                                    _remainingSeconds.putIfAbsent(
                                      idx,
                                      () => defaultSec > 0 ? defaultSec : 300,
                                    );
                                    if ((_remainingSeconds[idx] ?? 0) == 0) {
                                      _remainingSeconds[idx] =
                                          defaultSec > 0 ? defaultSec : 300;
                                    }
                                    _runningTimers[idx] = !running;
                                  });
                                },
                                onReset: () {
                                  setState(() {
                                    _runningTimers[idx] = false;
                                    _remainingSeconds[idx] =
                                        defaultSec > 0 ? defaultSec : 300;
                                  });
                                },
                                onAddMinute: () {
                                  setState(() {
                                    _remainingSeconds[idx] = remaining + 60;
                                  });
                                },
                              )
                            else
                              OutlinedButton.icon(
                                onPressed: () {
                                  setState(() {
                                    _remainingSeconds[idx] = 300;
                                    _runningTimers[idx] = false;
                                  });
                                },
                                icon: const Icon(Icons.timer_outlined),
                                label: const Text('Adaugă cronometru (5 min)'),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  child: Row(
                    children: [
                      if (_currentStep > 0)
                        OutlinedButton.icon(
                          onPressed: () {
                            _pageController.previousPage(
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeOut,
                            );
                          },
                          icon: const Icon(Icons.arrow_back_rounded),
                          label: const Text('Anterior'),
                        ),
                      if (_currentStep > 0) const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () async {
                            if (!isLast) {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeOut,
                              );
                            } else {
                              HapticFeedback.heavyImpact();
                              await ref
                                  .read(recipeRepositoryProvider)
                                  .recordCooked(
                                    recipe.id,
                                    servings: widget.servings,
                                  );
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Poftă bună! Rețeta a fost salvată în istoric.',
                                  ),
                                ),
                              );
                              context.pop();
                            }
                          },
                          icon: Icon(
                            isLast
                                ? Icons.check_circle_rounded
                                : Icons.arrow_forward_rounded,
                          ),
                          label: Text(
                            isLast ? 'Am terminat de gătit!' : 'Pasul următor',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showIngredientsSheet(
    BuildContext context,
    List<RecipeIngredientWithDetails> items,
    double scale,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.65,
            maxChildSize: 0.9,
            builder: (ctx, scrollCtrl) => ListView(
              controller: scrollCtrl,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              children: [
                Text(
                  'Ingrediente (${widget.servings} porții)',
                  style: Theme.of(ctx)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10),
                ...items.map((item) {
                  final id = item.recipeIngredient.id;
                  final checked = _checkedIngredientIds.contains(id);
                  final scaledQty = item.recipeIngredient.quantity * scale;
                  return CheckboxListTile(
                    value: checked,
                    title: Text(
                      item.recipeIngredient.displayName,
                      style: TextStyle(
                        fontSize: 16,
                        decoration:
                            checked ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    secondary: Text(
                      UnitsCatalog.formatQuantity(
                        scaledQty,
                        item.recipeIngredient.unit,
                      ),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    onChanged: (v) {
                      HapticFeedback.selectionClick();
                      setSheetState(() {
                        if (v == true) {
                          _checkedIngredientIds.add(id);
                        } else {
                          _checkedIngredientIds.remove(id);
                        }
                      });
                      setState(() {});
                    },
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TimerCard extends StatelessWidget {
  const _TimerCard({
    required this.remainingSeconds,
    required this.running,
    required this.onToggle,
    required this.onReset,
    required this.onAddMinute,
  });

  final int remainingSeconds;
  final bool running;
  final VoidCallback onToggle;
  final VoidCallback onReset;
  final VoidCallback onAddMinute;

  @override
  Widget build(BuildContext context) {
    final mins = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (remainingSeconds % 60).toString().padLeft(2, '0');
    final theme = Theme.of(context);

    return Card(
      color: running
          ? theme.colorScheme.secondary.withValues(alpha: 0.14)
          : theme.colorScheme.surfaceContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$mins:$secs',
              style: theme.textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.w800,
                fontFeatures: const [FontFeature.tabularFigures()],
                color: running
                    ? theme.colorScheme.secondary
                    : theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FilledButton.icon(
                  onPressed: onToggle,
                  icon: Icon(
                    running ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  ),
                  label: Text(running ? 'Pauză' : 'Pornește'),
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  tooltip: '+1 minut',
                  onPressed: onAddMinute,
                  icon: const Icon(Icons.more_time_rounded),
                ),
                const SizedBox(width: 4),
                IconButton.filledTonal(
                  tooltip: 'Resetează',
                  onPressed: onReset,
                  icon: const Icon(Icons.replay_rounded),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
