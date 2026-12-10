import 'package:drift/drift.dart';
import 'package:masamea/core/constants/lidl_aisles.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/utils/string_utils.dart';
import 'package:uuid/uuid.dart';

class PantryRepository {
  PantryRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Stream<List<PantryItem>> watchAllItems() {
    return _db.select(_db.pantryItems).watch().map((items) {
      final list = items.toList()
        ..sort((a, b) {
          // Produsele cu dată de expirare cele mai apropiate primele
          if (a.expiryDate != null && b.expiryDate != null) {
            return a.expiryDate!.compareTo(b.expiryDate!);
          }
          if (a.expiryDate != null) return -1;
          if (b.expiryDate != null) return 1;
          return a.name.toLowerCase().compareTo(b.name.toLowerCase());
        });
      return list;
    });
  }

  Future<List<PantryItem>> getExpiringItems({int withinDays = 3}) async {
    final all = await _db.select(_db.pantryItems).get();
    final now = DateTime.now();
    final cutoff =
        DateTime(now.year, now.month, now.day).add(Duration(days: withinDays));
    return all
        .where((i) => i.expiryDate != null && !i.expiryDate!.isAfter(cutoff))
        .toList();
  }

  Future<void> upsertItem({
    String? id,
    required String name,
    required double quantity,
    required String unit,
    String? lidlAisle,
    DateTime? expiryDate,
  }) async {
    final cleanName = name.trim();
    if (cleanName.isEmpty) return;
    final norm = normalizeRo(cleanName);
    final cleanUnit = UnitsCatalog.normalizeUnitKey(unit);
    final resolvedAisle = lidlAisle ?? LidlAisle.guessFromName(cleanName).key;
    final now = DateTime.now();

    final matchingIng = await (_db.select(_db.ingredients)
          ..where((i) => i.normalizedName.equals(norm)))
        .getSingleOrNull();

    if (id != null) {
      await (_db.update(_db.pantryItems)..where((p) => p.id.equals(id))).write(
        PantryItemsCompanion(
          ingredientId: Value(matchingIng?.id),
          name: Value(cleanName),
          normalizedName: Value(norm),
          quantity: Value(quantity > 0 ? quantity : 1),
          unit: Value(cleanUnit),
          lidlAisle: Value(resolvedAisle),
          expiryDate: Value(expiryDate),
          updatedAt: Value(now),
        ),
      );
      return;
    }

    // Dacă există deja un produs cu același nume și fără conflict de expirare, adună cantitatea
    final existing = await (_db.select(_db.pantryItems)
          ..where((p) => p.normalizedName.equals(norm)))
        .get();
    if (existing.isNotEmpty) {
      final first = existing.first;
      final summed = UnitsCatalog.addQuantities(
        first.quantity,
        first.unit,
        quantity,
        cleanUnit,
      );
      if (summed != null) {
        await (_db.update(_db.pantryItems)..where((p) => p.id.equals(first.id)))
            .write(
          PantryItemsCompanion(
            quantity: Value(summed.quantity),
            unit: Value(summed.unit),
            expiryDate: expiryDate != null
                ? Value(expiryDate)
                : const Value.absent(),
            updatedAt: Value(now),
          ),
        );
        return;
      }
    }

    await _db.into(_db.pantryItems).insert(
          PantryItemsCompanion.insert(
            id: 'pan_${_uuid.v4().substring(0, 10)}',
            ingredientId: Value(matchingIng?.id),
            name: cleanName,
            normalizedName: norm,
            quantity: quantity > 0 ? quantity : 1,
            unit: cleanUnit,
            lidlAisle: Value(resolvedAisle),
            expiryDate: Value(expiryDate),
            addedAt: Value(now),
            updatedAt: Value(now),
          ),
        );
  }

  Future<void> deleteItem(String id) async {
    await (_db.delete(_db.pantryItems)..where((p) => p.id.equals(id))).go();
  }

  Future<int> clearExpired() async {
    final today = DateTime.now();
    final startOfToday = DateTime(today.year, today.month, today.day);
    return (_db.delete(_db.pantryItems)
          ..where(
            (p) =>
                p.expiryDate.isNotNull() &
                p.expiryDate.isSmallerThanValue(startOfToday),
          ))
        .go();
  }
}
