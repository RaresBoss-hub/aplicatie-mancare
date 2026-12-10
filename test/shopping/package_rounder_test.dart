import 'package:flutter_test/flutter_test.dart';
import 'package:masamea/core/constants/units.dart';
import 'package:masamea/features/shopping/domain/package_rounder.dart';

void main() {
  group('UnitsCatalog Romanian plurals (no lg / lgț)', () {
    test('formats lingură/linguri and linguriță/lingurițe with proper agreement',
        () {
      expect(UnitsCatalog.formatQuantity(1, 'lingura'), '1 lingură');
      expect(UnitsCatalog.formatQuantity(0.5, 'lingura'), '½ lingură');
      expect(UnitsCatalog.formatQuantity(2, 'lingura'), '2 linguri');
      expect(UnitsCatalog.formatQuantity(1.5, 'lingura'), '1,5 linguri');

      expect(UnitsCatalog.formatQuantity(1, 'lingurita'), '1 linguriță');
      expect(UnitsCatalog.formatQuantity(0.5, 'lingurita'), '½ linguriță');
      expect(UnitsCatalog.formatQuantity(3, 'lingurita'), '3 lingurițe');

      for (final u in UnitsCatalog.units.values) {
        expect(u.shortLabel, isNot('lg'));
        expect(u.shortLabel, isNot('lgț'));
        expect(u.pluralLabel, isNot('lg'));
        expect(u.pluralLabel, isNot('lgț'));
      }
    });
  });

  group('PackageRounder (Lidl Romania standard packs)', () {
    test('rounds eggs to 6, 10, 12 or multiples of 10 (e.g. 19 -> 20)', () {
      final r5 = PackageRounder.round(
        name: 'Ouă',
        neededQty: 5,
        neededUnit: 'buc',
        lidlAisle: 'lactate_oua',
      );
      expect(r5.buyQty, 6);
      expect(r5.neededQty, 5);

      final r8 = PackageRounder.round(
        name: 'Ouă',
        neededQty: 8,
        neededUnit: 'buc',
        lidlAisle: 'lactate_oua',
      );
      expect(r8.buyQty, 10);

      final r11 = PackageRounder.round(
        name: 'Ouă',
        neededQty: 11,
        neededUnit: 'buc',
        lidlAisle: 'lactate_oua',
      );
      expect(r11.buyQty, 12);

      final r19 = PackageRounder.round(
        name: 'Ouă',
        neededQty: 19,
        neededUnit: 'buc',
        lidlAisle: 'lactate_oua',
      );
      expect(r19.neededQty, 19);
      expect(r19.buyQty, 20);
      expect(r19.comparisonSubtitle, contains('19'));
      expect(r19.comparisonSubtitle, contains('20'));
    });

    test('rounds whole vegetables, bakery, and herbs upward to whole units',
        () {
      final rosii = PackageRounder.round(
        name: 'Roșii',
        neededQty: 2.3,
        neededUnit: 'buc',
        lidlAisle: 'legume_fructe',
      );
      expect(rosii.buyQty, 3);
      expect(rosii.buyUnit, 'buc');

      final tortilla = PackageRounder.round(
        name: 'Lipie tortilla',
        neededQty: 3.5,
        neededUnit: 'buc',
        lidlAisle: 'panificatie',
      );
      expect(tortilla.buyQty, 4);
      expect(tortilla.buyUnit, 'buc');

      final patrunjel = PackageRounder.round(
        name: 'Pătrunjel proaspăt',
        neededQty: 0.5,
        neededUnit: 'legatura',
        lidlAisle: 'legume_fructe',
      );
      expect(patrunjel.buyQty, 1);
      expect(patrunjel.buyUnit, 'legatura');

      // Regresie: Pesto de busuioc (în grame) NU trebuie tratat ca legături de busuioc!
      final pesto = PackageRounder.round(
        name: 'Pesto de busuioc',
        neededQty: 90,
        neededUnit: 'g',
        lidlAisle: 'conserve_bacanie',
      );
      expect(pesto.buyQty, 190);
      expect(pesto.buyUnit, 'g');
    });

    test('rounds spinach to 200 g and arugula to 125 g packs', () {
      final spanac = PackageRounder.round(
        name: 'Spanac proaspăt',
        neededQty: 150,
        neededUnit: 'g',
        lidlAisle: 'legume_fructe',
      );
      expect(spanac.buyQty, 200);
      expect(spanac.buyUnit, 'g');

      final rucola = PackageRounder.round(
        name: 'Rucola',
        neededQty: 140,
        neededUnit: 'g',
        lidlAisle: 'legume_fructe',
      );
      expect(rucola.buyQty, 250);
      expect(rucola.buyUnit, 'g');
    });

    test('rounds meat up to 100 g steps and pantry/dairy/cans to Lidl packs',
        () {
      final pui = PackageRounder.round(
        name: 'Piept de pui',
        neededQty: 340,
        neededUnit: 'g',
        lidlAisle: 'carne_mezeluri',
      );
      expect(pui.buyQty, 400);
      expect(pui.buyUnit, 'g');

      final conserva = PackageRounder.round(
        name: 'Roșii cuburi conservă',
        neededQty: 250,
        neededUnit: 'g',
        lidlAisle: 'conserve_bacanie',
      );
      expect(conserva.buyQty, 400);
      expect(conserva.buyUnit, 'g');

      final paste = PackageRounder.round(
        name: 'Paste penne',
        neededQty: 320,
        neededUnit: 'g',
        lidlAisle: 'paste_orez_cereale',
      );
      expect(paste.buyQty, 500);
      expect(paste.buyUnit, 'g');

      final lapte = PackageRounder.round(
        name: 'Lapte',
        neededQty: 600,
        neededUnit: 'ml',
        lidlAisle: 'lactate_oua',
      );
      expect(lapte.buyQty, 1);
      expect(lapte.buyUnit, 'l');
    });

    test('classifies spices and oils as pantry staples (1 borcan / 1 sticlă)',
        () {
      final boia = PackageRounder.round(
        name: 'Boia dulce',
        neededQty: 0.8,
        neededUnit: 'lingurita',
        lidlAisle: 'condimente_uleiuri',
      );
      expect(boia.isPantryStaple, isTrue);
      expect(boia.buyQty, 1);
      expect(boia.buyUnit, 'borcan');

      final ulei = PackageRounder.round(
        name: 'Ulei de măsline',
        neededQty: 3,
        neededUnit: 'lingura',
        lidlAisle: 'condimente_uleiuri',
      );
      expect(ulei.isPantryStaple, isTrue);
      expect(ulei.buyQty, 1);
      expect(ulei.buyUnit, 'sticla');

      final mustar = PackageRounder.round(
        name: 'Muștar',
        neededQty: 1.5,
        neededUnit: 'lingurita',
        lidlAisle: 'condimente_uleiuri',
      );
      expect(mustar.isPantryStaple, isTrue);
      expect(mustar.buyUnit, 'borcan');
    });
  });
}
