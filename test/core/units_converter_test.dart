import 'package:flutter_test/flutter_test.dart';
import 'package:masamea/core/constants/units.dart';

void main() {
  group('UnitsCatalog', () {
    test('normalizes Romanian unit aliases', () {
      expect(UnitsCatalog.normalizeUnitKey('lingurițe'), 'lingurita');
      expect(UnitsCatalog.normalizeUnitKey('Lingură'), 'lingura');
      expect(UnitsCatalog.normalizeUnitKey('bucăți'), 'buc');
      expect(UnitsCatalog.normalizeUnitKey('kg'), 'kg');
      expect(UnitsCatalog.normalizeUnitKey('grame'), 'g');
    });

    test('adds mass quantities and upgrades to kg >= 1000 g', () {
      final sum1 = UnitsCatalog.addQuantities(200, 'g', 300, 'g');
      expect(sum1, isNotNull);
      expect(sum1!.quantity, 500);
      expect(sum1.unit, 'g');

      final sum2 = UnitsCatalog.addQuantities(700, 'g', 500, 'g');
      expect(sum2, isNotNull);
      expect(sum2!.quantity, closeTo(1.2, 0.01));
      expect(sum2.unit, 'kg');

      final sum3 = UnitsCatalog.addQuantities(1.5, 'kg', 500, 'g');
      expect(sum3, isNotNull);
      expect(sum3!.quantity, closeTo(2.0, 0.01));
      expect(sum3.unit, 'kg');
    });

    test('adds volume quantities across ml, l, lingurita, lingura', () {
      final sum = UnitsCatalog.addQuantities(500, 'ml', 0.75, 'l');
      expect(sum, isNotNull);
      expect(sum!.quantity, closeTo(1.25, 0.01));
      expect(sum.unit, 'l');

      final spoons = UnitsCatalog.addQuantities(2, 'lingurita', 1, 'lingura');
      expect(spoons, isNotNull);
      // 2 * 5 ml + 1 * 15 ml = 25 ml -> 1.7 lingura (25 / 15 = 1.666)
      expect(spoons!.unit, 'lingura');
      expect(spoons.quantity, closeTo(1.7, 0.1));
    });

    test('subtracts pantry quantities and clamps at 0', () {
      final rem = UnitsCatalog.subtractQuantities(1, 'kg', 300, 'g');
      expect(rem, isNotNull);
      expect(rem!.quantity, 700);
      expect(rem.unit, 'g');

      final zero = UnitsCatalog.subtractQuantities(200, 'g', 500, 'g');
      expect(zero, isNotNull);
      expect(zero!.quantity, 0);
    });

    test('returns null for incompatible dimensions', () {
      expect(UnitsCatalog.addQuantities(200, 'g', 2, 'buc'), isNull);
      expect(UnitsCatalog.subtractQuantities(1, 'l', 100, 'g'), isNull);
    });

    test('formats clean Romanian numbers and fractions', () {
      expect(UnitsCatalog.formatQuantity(0.5, 'buc'), '½ buc');
      expect(UnitsCatalog.formatQuantity(500, 'g'), '500 g');
      expect(UnitsCatalog.formatQuantity(1.25, 'kg'), '1,3 kg');
    });
  });
}
