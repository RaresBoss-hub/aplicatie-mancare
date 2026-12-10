import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/lidl_reference_prices.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:masamea/features/planner/providers/planner_providers.dart';
import 'package:masamea/features/recipes/providers/recipes_providers.dart';
import 'package:masamea/features/shopping/providers/shopping_providers.dart';

enum _PriceFilter { all, unconfirmed, confirmed }

/// Ecran local și editabil cu tabelul de prețuri de referință Lidl.
/// Prețurile confirmate de utilizator au prioritate absolută și sunt diferențiate vizual
/// de prețurile orientative („preț estimat — neconfirmat”).
class ReferencePricesScreen extends ConsumerStatefulWidget {
  const ReferencePricesScreen({super.key});

  @override
  ConsumerState<ReferencePricesScreen> createState() =>
      _ReferencePricesScreenState();
}

class _ReferencePricesScreenState extends ConsumerState<ReferencePricesScreen> {
  final _searchCtrl = TextEditingController();
  _PriceFilter _filter = _PriceFilter.all;
  String? _selectedAisle;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ingsAsync = ref.watch(allIngredientsStreamProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Prețuri de referință Lidl'),
      ),
      body: ingsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Eroare: $e')),
        data: (allIngs) {
          final confirmedCount = allIngs.where((i) => i.isUserPrice).length;
          final unconfirmedCount = allIngs.length - confirmedCount;
          final normQ = normalizeRo(_searchCtrl.text);

          final filtered = allIngs.where((i) {
            if (_filter == _PriceFilter.confirmed && !i.isUserPrice) {
              return false;
            }
            if (_filter == _PriceFilter.unconfirmed && i.isUserPrice) {
              return false;
            }
            if (_selectedAisle != null &&
                i.defaultLidlAisle != _selectedAisle) {
              return false;
            }
            if (normQ.isNotEmpty && !i.normalizedName.contains(normQ)) {
              return false;
            }
            return true;
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.info_outline_rounded,
                              size: 18,
                              color: AppColors.warning,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '$confirmedCount prețuri confirmate de tine • $unconfirmedCount prețuri estimate (neconfirmate)',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Prețurile marcate „estimat” sunt valori orientative de raft (Lidl România). Atinge orice produs ca să introduci prețul real din magazinul tău — acesta va avea mereu prioritate.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
                child: TextField(
                  controller: _searchCtrl,
                  decoration: InputDecoration(
                    hintText: 'Caută ingredient (ex: piept de pui, ouă, orez)...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    isDense: true,
                    suffixIcon: _searchCtrl.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() {});
                            },
                          )
                        : null,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    ChoiceChip(
                      label: Text('Toate (${allIngs.length})'),
                      selected: _filter == _PriceFilter.all,
                      onSelected: (_) =>
                          setState(() => _filter = _PriceFilter.all),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text('Neconfirmate ($unconfirmedCount)'),
                      selected: _filter == _PriceFilter.unconfirmed,
                      onSelected: (_) =>
                          setState(() => _filter = _PriceFilter.unconfirmed),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text('Confirmate ($confirmedCount)'),
                      selected: _filter == _PriceFilter.confirmed,
                      onSelected: (_) =>
                          setState(() => _filter = _PriceFilter.confirmed),
                    ),
                    const SizedBox(width: 12),
                    ...LidlAisle.values.take(10).map((aisle) {
                      final sel = _selectedAisle == aisle.key;
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: FilterChip(
                          label: Text(aisle.shortLabel),
                          selected: sel,
                          onSelected: (v) => setState(
                            () => _selectedAisle = v ? aisle.key : null,
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 6),
                  itemBuilder: (context, idx) {
                    final ing = filtered[idx];
                    final aisle = LidlAisle.fromKey(ing.defaultLidlAisle);
                    final hasPrice =
                        ing.estimatedPrice != null && ing.estimatedPrice! > 0;
                    final refLabel = (ing.priceReferenceQty != null &&
                            ing.priceReferenceUnit != null)
                        ? ' / ${UnitsCatalog.formatQuantity(ing.priceReferenceQty!, ing.priceReferenceUnit!)}'
                        : '';

                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: aisle.color.withValues(alpha: 0.14),
                          child: Icon(aisle.icon, size: 18, color: aisle.color),
                        ),
                        title: Text(
                          ing.canonicalName,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                          aisle.label,
                          style: theme.textTheme.bodySmall,
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              hasPrice
                                  ? '${ing.isUserPrice ? '' : '~'}${ing.estimatedPrice!.toStringAsFixed(2)} lei$refLabel'
                                  : 'Fără preț',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 13.5,
                                color: ing.isUserPrice
                                    ? AppColors.primary
                                    : AppColors.warning,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: (ing.isUserPrice
                                        ? AppColors.primary
                                        : AppColors.warning)
                                    .withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                ing.isUserPrice
                                    ? 'confirmat ✓'
                                    : 'preț estimat',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: ing.isUserPrice
                                      ? AppColors.primary
                                      : AppColors.warning,
                                ),
                              ),
                            ),
                          ],
                        ),
                        onTap: () => _openEditDialog(ing),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _openEditDialog(Ingredient ing) async {
    final priceCtrl = TextEditingController(
      text: ing.estimatedPrice != null
          ? ing.estimatedPrice!.toStringAsFixed(2)
          : '',
    );
    final qtyCtrl = TextEditingController(
      text: (ing.priceReferenceQty ?? 1).toString(),
    );
    var unit = UnitsCatalog.normalizeUnitKey(
      ing.priceReferenceUnit ?? ing.defaultUnit,
    );
    if (!UnitsCatalog.units.containsKey(unit)) unit = 'g';

    final refFallback = LidlReferencePrices.lookup(ing.canonicalName);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final bottomInset = MediaQuery.of(ctx).viewInsets.bottom;
          return Padding(
            padding: EdgeInsets.fromLTRB(20, 4, 20, bottomInset + 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ing.canonicalName,
                  style: Theme.of(ctx)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  ing.isUserPrice
                      ? 'Preț confirmat de tine'
                      : 'Preț estimat orientativ (neconfirmat)',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: ing.isUserPrice
                        ? AppColors.primary
                        : AppColors.warning,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: priceCtrl,
                  autofocus: true,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Preț Lidl (lei) *',
                    suffixText: 'lei',
                    prefixIcon: Icon(Icons.payments_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: qtyCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Pentru cantitatea',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: unit,
                        isExpanded: true,
                        decoration:
                            const InputDecoration(labelText: 'Unitate'),
                        items: UnitsCatalog.units.values
                            .map(
                              (u) => DropdownMenuItem(
                                value: u.key,
                                child: Text(u.label),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setSheetState(() => unit = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    if (ing.isUserPrice && refFallback != null)
                      TextButton(
                        onPressed: () async {
                          await ref
                              .read(appDatabaseProvider)
                              .updateIngredientPrice(
                                ingredientId: ing.id,
                                priceRon: refFallback.priceRon,
                                refQty: refFallback.refQty,
                                refUnit: refFallback.refUnit,
                                isUserPrice: false,
                              );
                          await ref
                              .read(shoppingRepositoryProvider)
                              .regenerateFromPlan(
                                weekStart: ref.read(selectedWeekStartProvider),
                              );
                          if (ctx.mounted) Navigator.pop(ctx);
                        },
                        child: const Text('Resetează la estimat'),
                      ),
                    const Spacer(),
                    FilledButton.icon(
                      onPressed: () async {
                        final price = double.tryParse(
                          priceCtrl.text.trim().replaceAll(',', '.'),
                        );
                        final qty = double.tryParse(
                              qtyCtrl.text.trim().replaceAll(',', '.'),
                            ) ??
                            1.0;
                        if (price == null || price <= 0) return;
                        HapticFeedback.lightImpact();
                        await ref
                            .read(appDatabaseProvider)
                            .updateIngredientPrice(
                              ingredientId: ing.id,
                              priceRon: price,
                              refQty: qty > 0 ? qty : 1,
                              refUnit: unit,
                              isUserPrice: true,
                            );
                        await ref
                            .read(shoppingRepositoryProvider)
                            .regenerateFromPlan(
                              weekStart: ref.read(selectedWeekStartProvider),
                            );
                        if (ctx.mounted) Navigator.pop(ctx);
                      },
                      icon: const Icon(Icons.check_rounded),
                      label: const Text('Salvează și confirmă'),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );

    priceCtrl.dispose();
    qtyCtrl.dispose();
  }
}
