import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/core/widgets/empty_state_view.dart';
import 'package:masamea/features/pantry/domain/pantry_matcher.dart';
import 'package:masamea/features/pantry/providers/pantry_providers.dart';
import 'package:masamea/features/planner/providers/planner_providers.dart';
import 'package:masamea/features/shopping/providers/shopping_providers.dart';

class PantryScreen extends ConsumerStatefulWidget {
  const PantryScreen({super.key});

  @override
  ConsumerState<PantryScreen> createState() => _PantryScreenState();
}

class _PantryScreenState extends ConsumerState<PantryScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  String _expiryFilter = 'all'; // all | soon | expired

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final itemsAsync = ref.watch(pantryItemsStreamProvider);
    final expiryDays =
        ref.watch(userPreferencesProvider).asData?.value.notifExpiryDaysBefore ??
            3;

    return Scaffold(
      appBar: AppBar(
        title: itemsAsync.maybeWhen(
          data: (list) => Text('Cămară (${list.length})'),
          orElse: () => const Text('Cămară'),
        ),
        bottom: TabBar(
          controller: _tabCtrl,
          tabs: const [
            Tab(icon: Icon(Icons.inventory_2_outlined), text: 'Inventar'),
            Tab(
              icon: Icon(Icons.auto_awesome_outlined),
              text: 'Ce pot găti acum?',
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showPantryEditorSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Produs'),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          _buildInventoryTab(itemsAsync, expiryDays),
          _buildCookableTab(),
        ],
      ),
    );
  }

  Widget _buildInventoryTab(
    AsyncValue<List<PantryItem>> itemsAsync,
    int expiryDays,
  ) {
    return itemsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Eroare: $e')),
      data: (allItems) {
        if (allItems.isEmpty) {
          return EmptyStateView(
            icon: Icons.kitchen_rounded,
            title: 'Cămara ta este goală',
            subtitle:
                'Adaugă produsele pe care le ai acasă (sau apasă „Am cumpărat” din Lista Lidl). Le scădem automat din cumpărături și îți sugerăm ce poți găti!',
            actionLabel: 'Adaugă primul produs',
            onAction: () => _showPantryEditorSheet(context),
          );
        }

        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final soonCutoff = today.add(Duration(days: expiryDays));

        final expiredCount = allItems
            .where((i) => i.expiryDate != null && i.expiryDate!.isBefore(today))
            .length;
        final soonCount = allItems
            .where(
              (i) =>
                  i.expiryDate != null &&
                  !i.expiryDate!.isBefore(today) &&
                  !i.expiryDate!.isAfter(soonCutoff),
            )
            .length;

        final filtered = allItems.where((item) {
          if (_expiryFilter == 'expired') {
            return item.expiryDate != null && item.expiryDate!.isBefore(today);
          }
          if (_expiryFilter == 'soon') {
            return item.expiryDate != null &&
                !item.expiryDate!.isAfter(soonCutoff);
          }
          return true;
        }).toList();

        return Column(
          children: [
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                children: [
                  ChoiceChip(
                    label: Text('Toate (${allItems.length})'),
                    selected: _expiryFilter == 'all',
                    onSelected: (_) => setState(() => _expiryFilter = 'all'),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text('Expiră curând (${soonCount + expiredCount})'),
                    selected: _expiryFilter == 'soon',
                    onSelected: (_) => setState(() => _expiryFilter = 'soon'),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text('Expirate ($expiredCount)'),
                    selected: _expiryFilter == 'expired',
                    onSelected: (_) =>
                        setState(() => _expiryFilter = 'expired'),
                  ),
                  if (expiredCount > 0) ...[
                    const SizedBox(width: 8),
                    ActionChip(
                      avatar: const Icon(
                        Icons.delete_sweep_outlined,
                        size: 16,
                        color: AppColors.danger,
                      ),
                      label: const Text('Curăță expirate'),
                      onPressed: () async {
                        final removed = await ref
                            .read(pantryRepositoryProvider)
                            .clearExpired();
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Am eliminat $removed produse expirate.'),
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(
                      child: Text('Niciun produs în această categorie.'),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (ctx, idx) {
                        final item = filtered[idx];
                        return _PantryItemCard(
                          item: item,
                          today: today,
                          expiryDays: expiryDays,
                          onTap: () =>
                              _showPantryEditorSheet(context, existing: item),
                          onDelete: () => ref
                              .read(pantryRepositoryProvider)
                              .deleteItem(item.id),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCookableTab() {
    final matchesAsync = ref.watch(pantryCookableRecipesProvider);

    return matchesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Eroare: $e')),
      data: (matches) {
        if (matches.isEmpty) {
          return EmptyStateView(
            icon: Icons.soup_kitchen_outlined,
            title: 'Adaugă câteva ingrediente în cămară',
            subtitle:
                'Odată ce ai produse în inventar, îți arătăm instant rețetele pe care le poți găti acum (cu prioritate pentru produsele care expiră curând).',
            actionLabel: 'Adaugă produse',
            onAction: () => _showPantryEditorSheet(context),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          itemCount: matches.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (ctx, idx) => _CookableMatchCard(
            match: matches[idx],
            onOpen: () => context.push('/recipes/${matches[idx].recipe.id}'),
            onAddMissingToShopping: () =>
                _addMissingToShoppingList(matches[idx]),
          ),
        );
      },
    );
  }

  Future<void> _addMissingToShoppingList(PantryRecipeMatch match) async {
    final weekStart = ref.read(selectedWeekStartProvider);
    final shoppingRepo = ref.read(shoppingRepositoryProvider);
    for (final missing in match.missingIngredients) {
      await shoppingRepo.addManualItem(
        weekStart: weekStart,
        name: missing.recipeIngredient.displayName,
        quantity: missing.recipeIngredient.quantity,
        unit: missing.recipeIngredient.unit,
        lidlAisle: missing.ingredient.defaultLidlAisle,
      );
    }
    if (!mounted) return;
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Am adăugat ${match.missingIngredients.length} ingrediente lipsă în Lista Lidl.',
        ),
      ),
    );
  }

  Future<void> _showPantryEditorSheet(
    BuildContext context, {
    PantryItem? existing,
  }) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final qtyCtrl = TextEditingController(
      text: existing != null ? existing.quantity.toString() : '1',
    );
    var unit = existing != null
        ? UnitsCatalog.normalizeUnitKey(existing.unit)
        : 'buc';
    if (!UnitsCatalog.units.containsKey(unit)) unit = 'buc';
    var aisle = existing?.lidlAisle ?? LidlAisle.altele.key;
    DateTime? expiryDate = existing?.expiryDate;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final bottomInset = MediaQuery.of(ctx).viewInsets.bottom;
          return Padding(
            padding: EdgeInsets.fromLTRB(20, 4, 20, bottomInset + 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    existing == null
                        ? 'Adaugă produs în cămară'
                        : 'Editează produs',
                    style: Theme.of(ctx)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: nameCtrl,
                    autofocus: existing == null,
                    decoration: const InputDecoration(
                      labelText: 'Produs *',
                      hintText: 'Ex: Ceapă, Ouă, Piept de pui, Orez...',
                    ),
                    onChanged: (v) {
                      if (existing == null && v.trim().length >= 3) {
                        setSheetState(
                          () => aisle = LidlAisle.guessFromName(v).key,
                        );
                      }
                    },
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
                          decoration:
                              const InputDecoration(labelText: 'Cantitate'),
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
                                  child: Text(
                                  u.label == u.shortLabel
                                      ? u.label
                                      : '${u.label} (${u.shortLabel})',
                                ),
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
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: aisle,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Categorie'),
                    items: LidlAisle.values
                        .map(
                          (a) => DropdownMenuItem(
                            value: a.key,
                            child: Text(a.label),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setSheetState(() => aisle = v);
                    },
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      const Icon(Icons.event_outlined, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          expiryDate == null
                              ? 'Dată expirare (opțional)'
                              : 'Expiră: ${DateFormat('d MMM yyyy', 'ro_RO').format(expiryDate!)}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      if (expiryDate != null)
                        IconButton(
                          tooltip: 'Șterge data',
                          icon: const Icon(Icons.clear_rounded, size: 18),
                          onPressed: () =>
                              setSheetState(() => expiryDate = null),
                        ),
                      TextButton(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate: expiryDate ??
                                DateTime.now().add(const Duration(days: 5)),
                            firstDate: DateTime.now()
                                .subtract(const Duration(days: 30)),
                            lastDate:
                                DateTime.now().add(const Duration(days: 730)),
                          );
                          if (picked != null) {
                            setSheetState(() => expiryDate = picked);
                          }
                        },
                        child: const Text('Alege data'),
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 8,
                    children: [
                      ('+3 zile', 3),
                      ('+7 zile', 7),
                      ('+14 zile', 14),
                      ('+30 zile', 30),
                    ].map((preset) {
                      return ActionChip(
                        label: Text(preset.$1),
                        onPressed: () {
                          final now = DateTime.now();
                          setSheetState(() {
                            expiryDate = DateTime(now.year, now.month, now.day)
                                .add(Duration(days: preset.$2));
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () async {
                        final name = nameCtrl.text.trim();
                        if (name.isEmpty) return;
                        final qty = double.tryParse(
                              qtyCtrl.text.trim().replaceAll(',', '.'),
                            ) ??
                            1.0;
                        await ref.read(pantryRepositoryProvider).upsertItem(
                              id: existing?.id,
                              name: name,
                              quantity: qty > 0 ? qty : 1,
                              unit: unit,
                              lidlAisle: aisle,
                              expiryDate: expiryDate,
                            );
                        HapticFeedback.lightImpact();
                        if (ctx.mounted) Navigator.pop(ctx);
                      },
                      icon: const Icon(Icons.check_rounded),
                      label: Text(existing == null ? 'Adaugă' : 'Salvează'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    nameCtrl.dispose();
    qtyCtrl.dispose();
  }
}

class _PantryItemCard extends StatelessWidget {
  const _PantryItemCard({
    required this.item,
    required this.today,
    required this.expiryDays,
    required this.onTap,
    required this.onDelete,
  });

  final PantryItem item;
  final DateTime today;
  final int expiryDays;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final aisle = LidlAisle.fromKey(item.lidlAisle);
    String? expiryLabel;
    Color? expiryColor;

    if (item.expiryDate != null) {
      final exp = DateTime(
        item.expiryDate!.year,
        item.expiryDate!.month,
        item.expiryDate!.day,
      );
      final diff = exp.difference(today).inDays;
      if (diff < 0) {
        expiryLabel = 'Expirat (${diff.abs()}z)';
        expiryColor = AppColors.danger;
      } else if (diff == 0) {
        expiryLabel = 'Expiră azi!';
        expiryColor = AppColors.danger;
      } else if (diff <= expiryDays) {
        expiryLabel = 'Expiră în $diff ${diff == 1 ? 'zi' : 'zile'}';
        expiryColor = AppColors.warning;
      } else {
        expiryLabel = DateFormat('d MMM', 'ro_RO').format(exp);
        expiryColor = AppColors.success;
      }
    }

    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: aisle.color.withValues(alpha: 0.14),
          foregroundColor: aisle.color,
          child: Icon(aisle.icon, size: 20),
        ),
        title: Text(
          item.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Row(
          children: [
            Text(aisle.shortLabel),
            if (expiryLabel != null) ...[
              const Text(' • '),
              Text(
                expiryLabel,
                style: TextStyle(
                  color: expiryColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                UnitsCatalog.formatQuantity(item.quantity, item.unit),
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Șterge',
              icon: const Icon(Icons.delete_outline_rounded, size: 20),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}

class _CookableMatchCard extends StatelessWidget {
  const _CookableMatchCard({
    required this.match,
    required this.onOpen,
    required this.onAddMissingToShopping,
  });

  final PantryRecipeMatch match;
  final VoidCallback onOpen;
  final VoidCallback onAddMissingToShopping;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pct = match.matchPercent;
    final badgeColor = pct >= 80
        ? AppColors.success
        : (pct >= 50 ? AppColors.warning : theme.colorScheme.primary);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: badgeColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$pct% ai în cămară (${match.matchedCount}/${match.totalCount})',
                      style: TextStyle(
                        color: badgeColor,
                        fontWeight: FontWeight.w800,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                  if (match.usesExpiringSoonCount > 0) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'Salvează ${match.usesExpiringSoonCount} aproap. exp.',
                        style: const TextStyle(
                          color: AppColors.secondary,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 8),
              Text(
                match.recipe.title,
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                '${match.recipe.totalMinutes} min • ${match.recipe.cuisine} • ${match.recipe.kcalPerServing} kcal',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              if (match.missingIngredients.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  'Lipsesc: ${match.missingIngredients.map((i) => i.recipeIngredient.displayName).join(', ')}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: onAddMissingToShopping,
                    icon: const Icon(Icons.add_shopping_cart_rounded, size: 17),
                    label: const Text('Adaugă lipsurile în listă'),
                  ),
                ),
              ] else ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.tonalIcon(
                    onPressed: onOpen,
                    icon: const Icon(Icons.play_arrow_rounded, size: 18),
                    label: const Text('Ai tot! Gătește acum'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
