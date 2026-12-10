import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/core/widgets/empty_state_view.dart';
import 'package:masamea/features/planner/domain/date_utils.dart';
import 'package:masamea/features/planner/providers/planner_providers.dart';
import 'package:masamea/features/shopping/data/shopping_exporter.dart';
import 'package:masamea/features/shopping/presentation/shopping_item_sheet.dart';
import 'package:masamea/features/shopping/providers/shopping_providers.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

sealed class _ShoppingListRow {
  const _ShoppingListRow();
}

class _AisleHeaderRow extends _ShoppingListRow {
  const _AisleHeaderRow({
    required this.aisle,
    required this.remaining,
    required this.total,
  });

  final LidlAisle aisle;
  final int remaining;
  final int total;
}

class _ShoppingItemRow extends _ShoppingListRow {
  const _ShoppingItemRow(this.item, {required this.isLastInSection});

  final ShoppingItem item;
  final bool isLastInSection;
}

class ShoppingScreen extends ConsumerStatefulWidget {
  const ShoppingScreen({super.key});

  @override
  ConsumerState<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends ConsumerState<ShoppingScreen> {
  static final _lidlOffersUri = Uri.parse('https://www.lidl.ro/oferte');

  bool _syncing = false;
  DateTime? _selectedFilterDate;
  bool _hideChecked = false;

  @override
  Widget build(BuildContext context) {
    final weekStart = ref.watch(selectedWeekStartProvider);
    final itemsAsync = ref.watch(currentWeekShoppingItemsProvider);
    final planIdAsync = ref.watch(currentWeekPlanIdProvider);
    final bigFont = ref.watch(shoppingBigFontModeProvider);
    final weeklyBudget = ref.watch(
      userPreferencesProvider
          .select((async) => async.asData?.value.weeklyBudgetRon),
    );
    final weekMeals =
        ref.watch(weekPlannedMealsProvider).asData?.value ?? const [];
    final hasWeekMeals = weekMeals.isNotEmpty;
    final weekTotalProtein = weekMeals.fold<double>(
      0,
      (sum, m) =>
          sum +
          (m.recipe == null ? 0 : m.effectiveProtein * m.meal.servings),
    );
    final weekProteinPerPerson = weekMeals.fold<double>(
      0,
      (sum, m) => sum + m.effectiveProtein,
    );

    final days = daysOfWeek(weekStart);
    final today = dateOnly(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: Text(bigFont ? 'Mod Magazin Lidl' : 'Listă Lidl'),
        actions: [
          IconButton(
            tooltip: bigFont
                ? 'Dezactivează modul magazin'
                : 'Mod magazin (font mare)',
            icon: Icon(
              bigFont
                  ? Icons.format_size_rounded
                  : Icons.text_increase_rounded,
              color: bigFont ? AppColors.secondary : null,
            ),
            onPressed: () {
              HapticFeedback.selectionClick();
              ref.read(shoppingBigFontModeProvider.notifier).toggle();
            },
          ),
          IconButton(
            tooltip: 'Actualizează lista din plan',
            icon: _syncing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync_rounded),
            onPressed: _syncing
                ? null
                : () =>
                    _syncFromPlan(weekStart, filterDate: _selectedFilterDate),
          ),
          PopupMenuButton<String>(
            tooltip: 'Export & Oferte',
            onSelected: (action) => _handleMenuAction(
              context,
              action: action,
              items: itemsAsync.asData?.value ?? const [],
              weekStart: weekStart,
              weeklyBudget: weeklyBudget,
            ),
            itemBuilder: (_) => [
              const PopupMenuItem(
                value: 'share_text',
                child: ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.share_rounded),
                  title: Text('Partajează ca text (WhatsApp/iMessage)'),
                ),
              ),
              const PopupMenuItem(
                value: 'copy_text',
                child: ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.copy_rounded),
                  title: Text('Copiază lista în clipboard'),
                ),
              ),
              const PopupMenuItem(
                value: 'export_pdf',
                child: ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.picture_as_pdf_outlined),
                  title: Text('Exportă ca PDF'),
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'lidl_offers',
                child: ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.local_offer_outlined),
                  title: Text('Verifică ofertele Lidl'),
                ),
              ),
              PopupMenuItem(
                value: 'toggle_hide_checked',
                child: ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    _hideChecked
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  title: Text(
                    _hideChecked
                        ? 'Arată produsele bifate'
                        : 'Ascunde produsele bifate',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showShoppingItemSheet(
          context,
          ref,
          weekStart: weekStart,
        ),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Produs'),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(
                      'Toată săptămâna (${formatWeekRangeRo(weekStart)})',
                    ),
                    selected: _selectedFilterDate == null,
                    onSelected: (_) => _switchScope(weekStart, null),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('Doar pentru azi'),
                    selected: _selectedFilterDate != null &&
                        isSameDay(_selectedFilterDate!, today),
                    onSelected: (_) => _switchScope(weekStart, today),
                  ),
                ),
                ...days.map((d) {
                  final sel = _selectedFilterDate != null &&
                      isSameDay(_selectedFilterDate!, d) &&
                      !isSameDay(d, today);
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text('${kWeekdayShortRo[d.weekday]} ${d.day}'),
                      selected: sel,
                      onSelected: (_) => _switchScope(weekStart, d),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: itemsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Eroare: $e')),
              data: (allItems) {
                if (allItems.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.shopping_cart_outlined,
                    title: !hasWeekMeals
                        ? 'Planul săptămânii este gol'
                        : 'Lista nu a fost generată încă',
                    subtitle: !hasWeekMeals
                        ? 'Generează mai întâi un plan în tab-ul Plan sau adaugă produse manual cu butonul „+ Produs”.'
                        : 'Apasă mai jos ca să unim automat toate ingredientele din plan, să scădem ce ai în cămară și să le grupăm pe raioanele Lidl.',
                    actionLabel:
                        hasWeekMeals ? 'Generează lista Lidl din plan' : null,
                    onAction: hasWeekMeals
                        ? () => _syncFromPlan(
                              weekStart,
                              filterDate: _selectedFilterDate,
                            )
                        : null,
                  );
                }

                final visibleItems = _hideChecked
                    ? allItems.where((i) => !i.isChecked).toList()
                    : allItems;

                final grouped = <LidlAisle, List<ShoppingItem>>{};
                for (final item in visibleItems) {
                  final aisle = LidlAisle.fromKey(item.lidlAisle);
                  grouped.putIfAbsent(aisle, () => []).add(item);
                }
                final sortedAisles = grouped.keys.toList()
                  ..sort((a, b) => a.order.compareTo(b.order));

                // Aplatizare în rânduri pentru SliverList.builder (randare leneșă)
                final rows = <_ShoppingListRow>[];
                for (final aisle in sortedAisles) {
                  final aisleItems = grouped[aisle]!;
                  final ordered = [
                    ...aisleItems.where((i) => !i.isChecked),
                    ...aisleItems.where((i) => i.isChecked),
                  ];
                  final remaining =
                      aisleItems.where((i) => !i.isChecked).length;
                  rows.add(
                    _AisleHeaderRow(
                      aisle: aisle,
                      remaining: remaining,
                      total: aisleItems.length,
                    ),
                  );
                  for (var idx = 0; idx < ordered.length; idx++) {
                    rows.add(
                      _ShoppingItemRow(
                        ordered[idx],
                        isLastInSection: idx == ordered.length - 1,
                      ),
                    );
                  }
                }

                final checkedCount = allItems.where((i) => i.isChecked).length;
                final pendingPantryCount = allItems
                    .where((i) => i.isChecked && !i.addedToPantry)
                    .length;
                final totalEst = allItems.fold<double>(
                  0,
                  (sum, i) => sum + (i.estimatedPrice ?? 0),
                );
                final planId = planIdAsync.asData?.value;

                return Column(
                  children: [
                    _ShoppingSummaryCard(
                      totalItems: allItems.length,
                      checkedItems: checkedCount,
                      estimatedTotal: totalEst,
                      weeklyBudget: weeklyBudget,
                      weekTotalProtein: weekTotalProtein,
                      weekProteinPerPerson: weekProteinPerPerson,
                      onOpenLidlOffers: _openLidlOffers,
                    ),
                    Expanded(
                      child: CustomScrollView(
                        slivers: [
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 120),
                            sliver: SliverList.builder(
                              itemCount: rows.length,
                              itemBuilder: (context, index) {
                                final row = rows[index];
                                if (row is _AisleHeaderRow) {
                                  return _AisleSectionHeader(
                                    aisle: row.aisle,
                                    remaining: row.remaining,
                                    total: row.total,
                                    bigFont: bigFont,
                                  );
                                }
                                final itemRow = row as _ShoppingItemRow;
                                final item = itemRow.item;
                                return RepaintBoundary(
                                  child: _ShoppingItemTile(
                                    key: ValueKey(item.id),
                                    item: item,
                                    bigFont: bigFont,
                                    isLastInSection: itemRow.isLastInSection,
                                    onToggle: () {
                                      HapticFeedback.lightImpact();
                                      ref
                                          .read(shoppingRepositoryProvider)
                                          .toggleChecked(
                                            item.id,
                                            item.isChecked,
                                          );
                                    },
                                    onEdit: () => showShoppingItemSheet(
                                      context,
                                      ref,
                                      weekStart: weekStart,
                                      existing: item,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (pendingPantryCount > 0 && planId != null)
                      SafeArea(
                        top: false,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(16, 8, 96, 12),
                          decoration: BoxDecoration(
                            color: Theme.of(context).scaffoldBackgroundColor,
                            border: Border(
                              top: BorderSide(
                                color: Theme.of(context)
                                    .dividerColor
                                    .withValues(alpha: 0.25),
                              ),
                            ),
                          ),
                          child: FilledButton.icon(
                            onPressed: () async {
                              HapticFeedback.mediumImpact();
                              final moved = await ref
                                  .read(shoppingRepositoryProvider)
                                  .moveCheckedToPantry(planId);
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Am adăugat $moved produse cumpărate în Cămară!',
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.kitchen_rounded),
                            label: Text(
                              'Am cumpărat ($pendingPantryCount) → Cămară',
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _switchScope(DateTime weekStart, DateTime? date) async {
    setState(() => _selectedFilterDate = date);
    await _syncFromPlan(weekStart, filterDate: date);
  }

  Future<void> _syncFromPlan(DateTime weekStart, {DateTime? filterDate}) async {
    setState(() => _syncing = true);
    await Future<void>.delayed(Duration.zero);
    try {
      final count = await ref
          .read(shoppingRepositoryProvider)
          .regenerateFromPlan(weekStart: weekStart, filterDate: filterDate);
      if (!mounted) return;
      final scopeLabel = filterDate == null
          ? 'toată săptămâna'
          : '${kWeekdayFullRo[filterDate.weekday]} ${filterDate.day}';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Lista actualizată pentru $scopeLabel ($count ingrediente din plan, după scăderea cămării).',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  Future<void> _openLidlOffers() async {
    try {
      final launched = await launchUrl(
        _lidlOffersUri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Nu am putut deschide https://www.lidl.ro/oferte'),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Deschide în browser: https://www.lidl.ro/oferte'),
          ),
        );
      }
    }
  }

  Future<void> _handleMenuAction(
    BuildContext context, {
    required String action,
    required List<ShoppingItem> items,
    required DateTime weekStart,
    required double? weeklyBudget,
  }) async {
    if (action == 'lidl_offers') {
      await _openLidlOffers();
      return;
    }
    if (action == 'toggle_hide_checked') {
      setState(() => _hideChecked = !_hideChecked);
      return;
    }

    if (items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lista este goală.')),
      );
      return;
    }

    final text = ShoppingExporter.formatAsPlainText(
      items: items,
      weekStart: weekStart,
    );

    if (action == 'copy_text') {
      await Clipboard.setData(ClipboardData(text: text));
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lista a fost copiată în clipboard.')),
        );
      }
    } else if (action == 'share_text') {
      try {
        await SharePlus.instance.share(
          ShareParams(
            text: text,
            subject: 'Listă Lidl (${formatWeekRangeRo(weekStart)})',
          ),
        );
      } catch (_) {
        await Clipboard.setData(ClipboardData(text: text));
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content:
                  Text('Lista a fost copiată în clipboard pentru trimitere.'),
            ),
          );
        }
      }
    } else if (action == 'export_pdf') {
      final bytes = await ShoppingExporter.buildPdfBytes(
        items: items,
        weekStart: weekStart,
        weeklyBudgetRon: weeklyBudget,
      );
      try {
        await Printing.sharePdf(
          bytes: bytes,
          filename:
              'lista_lidl_${weekStart.year}_${weekStart.month}_${weekStart.day}.pdf',
        );
      } catch (_) {
        await Printing.layoutPdf(onLayout: (_) async => bytes);
      }
    }
  }
}

class _AisleSectionHeader extends StatelessWidget {
  const _AisleSectionHeader({
    required this.aisle,
    required this.remaining,
    required this.total,
    required this.bigFont,
  });

  final LidlAisle aisle;
  final int remaining;
  final int total;
  final bool bigFont;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: aisle.color.withValues(alpha: 0.13),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
      ),
      child: Row(
        children: [
          Icon(aisle.icon, size: bigFont ? 22 : 18, color: aisle.color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '${aisle.order}. ${aisle.label}',
              style: TextStyle(
                fontSize: bigFont ? 17 : 14.5,
                fontWeight: FontWeight.w800,
                color: aisle.color,
              ),
            ),
          ),
          Text(
            '$remaining/$total',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: aisle.color,
            ),
          ),
        ],
      ),
    );
  }
}

class _ShoppingSummaryCard extends StatelessWidget {
  const _ShoppingSummaryCard({
    required this.totalItems,
    required this.checkedItems,
    required this.estimatedTotal,
    required this.weeklyBudget,
    required this.weekTotalProtein,
    required this.weekProteinPerPerson,
    required this.onOpenLidlOffers,
  });

  final int totalItems;
  final int checkedItems;
  final double estimatedTotal;
  final double? weeklyBudget;
  final double weekTotalProtein;
  final double weekProteinPerPerson;
  final VoidCallback onOpenLidlOffers;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final budgetRatio = (weeklyBudget != null && weeklyBudget! > 0)
        ? (estimatedTotal / weeklyBudget!)
        : null;
    final costPer100gProtein = (estimatedTotal > 0 && weekTotalProtein > 0)
        ? (estimatedTotal / weekTotalProtein) * 100.0
        : null;
    Color budgetColor = AppColors.primary;
    if (budgetRatio != null) {
      if (budgetRatio > 1.0) {
        budgetColor = AppColors.danger;
      } else if (budgetRatio >= 0.85) {
        budgetColor = AppColors.warning;
      }
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$checkedItems / $totalItems produse bifate',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          estimatedTotal > 0
                              ? 'Coș estimat: ${estimatedTotal.toStringAsFixed(2)} lei'
                                  '${weeklyBudget != null ? ' / ${weeklyBudget!.round()} lei' : ''}'
                              : 'Atinge creionul pe un produs pt. a introduce prețul',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: estimatedTotal > 0
                                ? budgetColor
                                : theme.colorScheme.onSurfaceVariant,
                            fontWeight: estimatedTotal > 0
                                ? FontWeight.w700
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: onOpenLidlOffers,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                    icon: const Icon(Icons.local_offer_outlined, size: 16),
                    label: const Text(
                      'Oferte Lidl',
                      style: TextStyle(fontSize: 12.5),
                    ),
                  ),
                ],
              ),
              if (budgetRatio != null && estimatedTotal > 0) ...[
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: budgetRatio.clamp(0.0, 1.0),
                    minHeight: 7,
                    color: budgetColor,
                    backgroundColor: budgetColor.withValues(alpha: 0.16),
                  ),
                ),
              ],
              if (weekProteinPerPerson > 0) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: Text(
                          'Proteine săpt.: ${weekProteinPerPerson.round()}g/pers. (total ${weekTotalProtein.round()}g)',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    if (costPer100gProtein != null)
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Text(
                            'Cost / 100g proteine: ~${costPer100gProtein.toStringAsFixed(2)} lei',
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.secondary,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ShoppingItemTile extends StatelessWidget {
  const _ShoppingItemTile({
    super.key,
    required this.item,
    required this.bigFont,
    required this.isLastInSection,
    required this.onToggle,
    required this.onEdit,
  });

  final ShoppingItem item;
  final bool bigFont;
  final bool isLastInSection;
  final VoidCallback onToggle;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final qtyText = UnitsCatalog.formatQuantity(item.quantity, item.unit);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.cardTheme.color ?? theme.colorScheme.surface,
        borderRadius: isLastInSection
            ? const BorderRadius.vertical(bottom: Radius.circular(14))
            : null,
        border: Border(
          left: BorderSide(color: theme.dividerColor.withValues(alpha: 0.16)),
          right: BorderSide(color: theme.dividerColor.withValues(alpha: 0.16)),
          bottom: BorderSide(color: theme.dividerColor.withValues(alpha: 0.16)),
        ),
      ),
      child: InkWell(
        onTap: onToggle,
        onLongPress: onEdit,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 10,
            vertical: bigFont ? 12 : 6,
          ),
          child: Row(
            children: [
              Transform.scale(
                scale: bigFont ? 1.25 : 1.0,
                child: Checkbox(
                  value: item.isChecked,
                  onChanged: (_) => onToggle(),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: TextStyle(
                        fontSize: bigFont ? 19 : 15,
                        fontWeight: FontWeight.w600,
                        decoration:
                            item.isChecked ? TextDecoration.lineThrough : null,
                        color: item.isChecked
                            ? theme.colorScheme.onSurfaceVariant
                            : null,
                      ),
                    ),
                    if (item.estimatedPrice != null || item.addedToPantry)
                      Text(
                        [
                          if (item.estimatedPrice != null)
                            '~${item.estimatedPrice!.toStringAsFixed(2)} lei',
                          if (item.addedToPantry) 'În cămară ✓',
                        ].join(' • '),
                        style: TextStyle(
                          fontSize: bigFont ? 14 : 12,
                          color: item.addedToPantry
                              ? AppColors.success
                              : theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: bigFont ? 12 : 9,
                    vertical: bigFont ? 6 : 4,
                  ),
                  child: Text(
                    qtyText,
                    style: TextStyle(
                      fontSize: bigFont ? 16 : 13.5,
                      fontWeight: FontWeight.w800,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Editează cantitate, raion sau preț',
                icon: Icon(
                  Icons.edit_outlined,
                  size: bigFont ? 22 : 18,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                onPressed: onEdit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
