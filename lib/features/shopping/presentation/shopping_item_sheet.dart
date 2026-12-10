import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/theme/app_theme.dart';
import 'package:masamea/features/shopping/providers/shopping_providers.dart';

/// Bottom sheet pentru adăugare manuală sau editare produs (cantitate, unitate, raion Lidl, preț memorat).
Future<void> showShoppingItemSheet(
  BuildContext context,
  WidgetRef ref, {
  required DateTime weekStart,
  ShoppingItem? existing,
}) async {
  final nameCtrl = TextEditingController(text: existing?.name ?? '');
  final qtyCtrl = TextEditingController(
    text: existing != null ? existing.quantity.toString() : '1',
  );
  final priceCtrl = TextEditingController(
    text: existing?.estimatedPrice != null
        ? existing!.estimatedPrice!.toStringAsFixed(2)
        : '',
  );
  var unit = existing != null
      ? UnitsCatalog.normalizeUnitKey(existing.unit)
      : 'buc';
  if (!UnitsCatalog.units.containsKey(unit)) unit = 'buc';
  var aisle = existing?.lidlAisle ?? LidlAisle.altele.key;
  var rememberPrice = true;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) {
        final bottomInset = MediaQuery.of(ctx).viewInsets.bottom;
        return Padding(
          padding: EdgeInsets.fromLTRB(20, 4, 20, bottomInset + 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      existing == null ? 'Adaugă produs' : 'Editează produs',
                      style: Theme.of(ctx)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const Spacer(),
                    if (existing != null)
                      IconButton(
                        tooltip: 'Șterge produsul',
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: AppColors.danger,
                        ),
                        onPressed: () async {
                          await ref
                              .read(shoppingRepositoryProvider)
                              .deleteItem(existing.id);
                          if (ctx.mounted) Navigator.pop(ctx);
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  autofocus: existing == null,
                  decoration: const InputDecoration(
                    labelText: 'Nume produs *',
                    hintText: 'Ex: Lapte, Detergent vase, Banane...',
                  ),
                  onChanged: (v) {
                    if (existing == null && v.trim().length >= 3) {
                      setState(() => aisle = LidlAisle.guessFromName(v).key);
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
                        decoration: const InputDecoration(labelText: 'Unitate'),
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
                          if (v != null) setState(() => unit = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: aisle,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Raion Lidl',
                    prefixIcon: Icon(Icons.store_outlined),
                  ),
                  items: LidlAisle.values
                      .map(
                        (a) => DropdownMenuItem(
                          value: a.key,
                          child: Row(
                            children: [
                              Icon(a.icon, size: 18, color: a.color),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${a.order}. ${a.label}',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => aisle = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Preț estimat (opțional, introdus de tine)',
                    hintText: 'Ex: 12.50',
                    suffixText: 'lei',
                    prefixIcon: Icon(Icons.payments_outlined),
                  ),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: rememberPrice,
                  title: const Text(
                    'Memorează prețul pentru cumpărăturile viitoare',
                    style: TextStyle(fontSize: 13.5),
                  ),
                  onChanged: (v) => setState(() => rememberPrice = v ?? true),
                ),
                const SizedBox(height: 10),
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
                      final price = double.tryParse(
                        priceCtrl.text.trim().replaceAll(',', '.'),
                      );
                      final repo = ref.read(shoppingRepositoryProvider);
                      HapticFeedback.lightImpact();

                      if (existing == null) {
                        await repo.addManualItem(
                          weekStart: weekStart,
                          name: name,
                          quantity: qty > 0 ? qty : 1,
                          unit: unit,
                          lidlAisle: aisle,
                          estimatedPrice:
                              price != null && price > 0 ? price : null,
                        );
                      } else {
                        await repo.updateItem(
                          item: existing,
                          name: name,
                          quantity: qty > 0 ? qty : 1,
                          unit: unit,
                          lidlAisle: aisle,
                          estimatedPrice:
                              price != null && price > 0 ? price : null,
                          rememberPrice: rememberPrice,
                        );
                      }
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    icon: const Icon(Icons.check_rounded),
                    label: Text(
                      existing == null ? 'Adaugă în listă' : 'Salvează',
                    ),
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
  priceCtrl.dispose();
}
