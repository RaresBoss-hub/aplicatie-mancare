import 'package:masamea/core/utils/string_utils.dart';

/// Preț orientativ de referință (Lidl România, neconfirmat până îl editează utilizatorul).
class ReferencePriceEntry {
  const ReferencePriceEntry({
    required this.priceRon,
    required this.refQty,
    required this.refUnit,
    this.isPantryStaple = false,
  });

  final double priceRon;
  final double refQty;
  final String refUnit;
  final bool isPantryStaple;
}

/// Tabel local de prețuri orientative (neconfirmate) pentru ingredientele uzuale Lidl România.
/// Orice preț introdus de utilizator în aplicație are prioritate (`isUserPrice = true`).
class LidlReferencePrices {
  static const Map<String, ReferencePriceEntry> byNormalizedName = {
    // ---- Carne & Mezeluri ----
    'piept de pui': ReferencePriceEntry(priceRon: 27.99, refQty: 1000, refUnit: 'g'),
    'pulpe de pui dezosate': ReferencePriceEntry(priceRon: 20.99, refQty: 1000, refUnit: 'g'),
    'pulpe de pui': ReferencePriceEntry(priceRon: 17.99, refQty: 1000, refUnit: 'g'),
    'ficatei de pui': ReferencePriceEntry(priceRon: 13.99, refQty: 500, refUnit: 'g'),
    'piept de curcan': ReferencePriceEntry(priceRon: 33.99, refQty: 1000, refUnit: 'g'),
    'carne tocata de curcan': ReferencePriceEntry(priceRon: 28.99, refQty: 1000, refUnit: 'g'),
    'sunca de curcan': ReferencePriceEntry(priceRon: 8.99, refQty: 150, refUnit: 'g'),
    'carne tocata de vita': ReferencePriceEntry(priceRon: 39.99, refQty: 1000, refUnit: 'g'),
    'pulpa de vita': ReferencePriceEntry(priceRon: 46.99, refQty: 1000, refUnit: 'g'),
    'carne tocata amestec': ReferencePriceEntry(priceRon: 24.99, refQty: 1000, refUnit: 'g'),
    'carne tocata de porc': ReferencePriceEntry(priceRon: 21.99, refQty: 1000, refUnit: 'g'),
    'pulpa de porc': ReferencePriceEntry(priceRon: 23.99, refQty: 1000, refUnit: 'g'),
    'muschiulet de porc': ReferencePriceEntry(priceRon: 34.99, refQty: 1000, refUnit: 'g'),
    'bacon': ReferencePriceEntry(priceRon: 10.99, refQty: 200, refUnit: 'g'),
    'carnati afumati': ReferencePriceEntry(priceRon: 14.99, refQty: 300, refUnit: 'g'),
    'coaste afumate': ReferencePriceEntry(priceRon: 24.99, refQty: 1000, refUnit: 'g'),

    // ---- Pește & Fructe de mare ----
    'ton in suc propriu': ReferencePriceEntry(priceRon: 8.99, refQty: 160, refUnit: 'g'),
    'macrou': ReferencePriceEntry(priceRon: 24.99, refQty: 1000, refUnit: 'g'),
    'pastrav proaspat': ReferencePriceEntry(priceRon: 34.99, refQty: 1000, refUnit: 'g'),
    'crap': ReferencePriceEntry(priceRon: 29.99, refQty: 1000, refUnit: 'g'),
    'file de cod': ReferencePriceEntry(priceRon: 44.99, refQty: 1000, refUnit: 'g'),
    'file de somon': ReferencePriceEntry(priceRon: 69.99, refQty: 1000, refUnit: 'g'),
    'creveti': ReferencePriceEntry(priceRon: 24.99, refQty: 250, refUnit: 'g'),

    // ---- Lactate & Ouă ----
    'oua': ReferencePriceEntry(priceRon: 11.99, refQty: 10, refUnit: 'buc'),
    'albus de ou': ReferencePriceEntry(priceRon: 14.99, refQty: 500, refUnit: 'g'),
    'branza de vaci': ReferencePriceEntry(priceRon: 6.99, refQty: 250, refUnit: 'g'),
    'iaurt grecesc': ReferencePriceEntry(priceRon: 8.49, refQty: 400, refUnit: 'g'),
    'iaurt natural': ReferencePriceEntry(priceRon: 4.99, refQty: 400, refUnit: 'g'),
    'iaurt de soia': ReferencePriceEntry(priceRon: 8.99, refQty: 400, refUnit: 'g'),
    'skyr': ReferencePriceEntry(priceRon: 9.49, refQty: 500, refUnit: 'g'),
    'lapte': ReferencePriceEntry(priceRon: 6.49, refQty: 1000, refUnit: 'ml'),
    'kefir': ReferencePriceEntry(priceRon: 5.49, refQty: 500, refUnit: 'ml'),
    'smantana': ReferencePriceEntry(priceRon: 7.49, refQty: 400, refUnit: 'g'),
    'smantana de gatit': ReferencePriceEntry(priceRon: 5.99, refQty: 200, refUnit: 'ml'),
    'unt': ReferencePriceEntry(priceRon: 10.99, refQty: 200, refUnit: 'g'),
    'mozzarella': ReferencePriceEntry(priceRon: 5.49, refQty: 125, refUnit: 'g'),
    'cascaval': ReferencePriceEntry(priceRon: 11.99, refQty: 250, refUnit: 'g'),
    'branza telemea': ReferencePriceEntry(priceRon: 9.99, refQty: 250, refUnit: 'g'),
    'branza feta': ReferencePriceEntry(priceRon: 10.99, refQty: 200, refUnit: 'g'),
    'branza cheddar': ReferencePriceEntry(priceRon: 12.99, refQty: 200, refUnit: 'g'),
    'crema de branza': ReferencePriceEntry(priceRon: 7.99, refQty: 200, refUnit: 'g'),
    'parmezan': ReferencePriceEntry(priceRon: 13.99, refQty: 100, refUnit: 'g'),
    'halloumi': ReferencePriceEntry(priceRon: 16.99, refQty: 225, refUnit: 'g'),
    'tofu natur': ReferencePriceEntry(priceRon: 6.49, refQty: 200, refUnit: 'g'),
    'tofu afumat': ReferencePriceEntry(priceRon: 6.99, refQty: 200, refUnit: 'g'),

    // ---- Paste, Orez, Cereale ----
    'orez alb': ReferencePriceEntry(priceRon: 6.99, refQty: 1000, refUnit: 'g'),
    'orez basmati': ReferencePriceEntry(priceRon: 10.99, refQty: 1000, refUnit: 'g'),
    'orez arborio': ReferencePriceEntry(priceRon: 11.99, refQty: 500, refUnit: 'g'),
    'paste penne': ReferencePriceEntry(priceRon: 4.99, refQty: 500, refUnit: 'g'),
    'spaghete': ReferencePriceEntry(priceRon: 4.99, refQty: 500, refUnit: 'g'),
    'paste integrale': ReferencePriceEntry(priceRon: 6.49, refQty: 500, refUnit: 'g'),
    'foi de lasagna': ReferencePriceEntry(priceRon: 7.99, refQty: 500, refUnit: 'g'),
    'gnocchi de cartofi': ReferencePriceEntry(priceRon: 6.99, refQty: 500, refUnit: 'g'),
    'taitei cu ou': ReferencePriceEntry(priceRon: 5.99, refQty: 400, refUnit: 'g'),
    'taitei de orez': ReferencePriceEntry(priceRon: 8.99, refQty: 250, refUnit: 'g'),
    'fulgi de ovaz': ReferencePriceEntry(priceRon: 4.49, refQty: 500, refUnit: 'g'),
    'malai': ReferencePriceEntry(priceRon: 4.99, refQty: 1000, refUnit: 'g'),
    'faina alba': ReferencePriceEntry(priceRon: 4.49, refQty: 1000, refUnit: 'g'),
    'gris': ReferencePriceEntry(priceRon: 4.99, refQty: 500, refUnit: 'g'),
    'granola': ReferencePriceEntry(priceRon: 11.99, refQty: 500, refUnit: 'g'),
    'bulgur': ReferencePriceEntry(priceRon: 7.99, refQty: 500, refUnit: 'g'),
    'cuscus': ReferencePriceEntry(priceRon: 7.49, refQty: 500, refUnit: 'g'),
    'quinoa': ReferencePriceEntry(priceRon: 14.99, refQty: 500, refUnit: 'g'),
    'linte rosie': ReferencePriceEntry(priceRon: 8.99, refQty: 500, refUnit: 'g'),
    'linte verde': ReferencePriceEntry(priceRon: 8.49, refQty: 500, refUnit: 'g'),
    'rondele de orez': ReferencePriceEntry(priceRon: 4.49, refQty: 12, refUnit: 'buc'),

    // ---- Panificație ----
    'paine integrala': ReferencePriceEntry(priceRon: 6.99, refQty: 16, refUnit: 'felie'),
    'paine alba': ReferencePriceEntry(priceRon: 4.99, refQty: 16, refUnit: 'felie'),
    'bagheta': ReferencePriceEntry(priceRon: 3.49, refQty: 1, refUnit: 'buc'),
    'chifla burger': ReferencePriceEntry(priceRon: 1.99, refQty: 1, refUnit: 'buc'),
    'chifla integrala': ReferencePriceEntry(priceRon: 1.79, refQty: 1, refUnit: 'buc'),
    'lipie tortilla': ReferencePriceEntry(priceRon: 1.49, refQty: 1, refUnit: 'buc'),
    'pesmet': ReferencePriceEntry(priceRon: 4.99, refQty: 500, refUnit: 'g'),
    'crutoane': ReferencePriceEntry(priceRon: 5.49, refQty: 100, refUnit: 'g'),

    // ---- Legume & Fructe ----
    'cartofi': ReferencePriceEntry(priceRon: 4.49, refQty: 1000, refUnit: 'g'),
    'cartof dulce': ReferencePriceEntry(priceRon: 3.99, refQty: 1, refUnit: 'buc'),
    'ceapa': ReferencePriceEntry(priceRon: 0.75, refQty: 1, refUnit: 'buc'),
    'ceapa rosie': ReferencePriceEntry(priceRon: 1.00, refQty: 1, refUnit: 'buc'),
    'ceapa verde': ReferencePriceEntry(priceRon: 2.49, refQty: 1, refUnit: 'buc'),
    'morcovi': ReferencePriceEntry(priceRon: 0.65, refQty: 1, refUnit: 'buc'),
    'pastarnac': ReferencePriceEntry(priceRon: 1.49, refQty: 1, refUnit: 'buc'),
    'telina radacina': ReferencePriceEntry(priceRon: 7.99, refQty: 1000, refUnit: 'g'),
    'usturoi': ReferencePriceEntry(priceRon: 2.50, refQty: 10, refUnit: 'catel'),
    'rosii': ReferencePriceEntry(priceRon: 1.80, refQty: 1, refUnit: 'buc'),
    'rosii cherry': ReferencePriceEntry(priceRon: 6.99, refQty: 250, refUnit: 'g'),
    'ardei gras': ReferencePriceEntry(priceRon: 2.49, refQty: 1, refUnit: 'buc'),
    'ardei kapia': ReferencePriceEntry(priceRon: 2.49, refQty: 1, refUnit: 'buc'),
    'ardei iute': ReferencePriceEntry(priceRon: 1.49, refQty: 1, refUnit: 'buc'),
    'castravete': ReferencePriceEntry(priceRon: 2.99, refQty: 1, refUnit: 'buc'),
    'dovlecel': ReferencePriceEntry(priceRon: 2.99, refQty: 1, refUnit: 'buc'),
    'vinete': ReferencePriceEntry(priceRon: 3.99, refQty: 1, refUnit: 'buc'),
    'ciuperci champignon': ReferencePriceEntry(priceRon: 7.99, refQty: 500, refUnit: 'g'),
    'broccoli': ReferencePriceEntry(priceRon: 7.99, refQty: 500, refUnit: 'g'),
    'conopida': ReferencePriceEntry(priceRon: 8.99, refQty: 1000, refUnit: 'g'),
    'varza alba': ReferencePriceEntry(priceRon: 4.49, refQty: 1000, refUnit: 'g'),
    'varza murata': ReferencePriceEntry(priceRon: 7.99, refQty: 1000, refUnit: 'g'),
    'spanac proaspat': ReferencePriceEntry(priceRon: 5.99, refQty: 200, refUnit: 'g'),
    'rucola': ReferencePriceEntry(priceRon: 5.49, refQty: 125, refUnit: 'g'),
    'salata verde': ReferencePriceEntry(priceRon: 3.99, refQty: 1, refUnit: 'buc'),
    'dovleac placintar': ReferencePriceEntry(priceRon: 5.99, refQty: 1000, refUnit: 'g'),
    'sfecla rosie': ReferencePriceEntry(priceRon: 4.99, refQty: 1000, refUnit: 'g'),
    'ghimbir proaspat': ReferencePriceEntry(priceRon: 19.99, refQty: 1000, refUnit: 'g'),
    'patrunjel proaspat': ReferencePriceEntry(priceRon: 2.49, refQty: 1, refUnit: 'legatura'),
    'marar proaspat': ReferencePriceEntry(priceRon: 2.49, refQty: 1, refUnit: 'legatura'),
    'busuioc proaspat': ReferencePriceEntry(priceRon: 4.99, refQty: 1, refUnit: 'legatura'),
    'leustean proaspat': ReferencePriceEntry(priceRon: 2.49, refQty: 1, refUnit: 'legatura'),
    'coriandru proaspat': ReferencePriceEntry(priceRon: 4.99, refQty: 1, refUnit: 'legatura'),
    'lamaie': ReferencePriceEntry(priceRon: 1.49, refQty: 1, refUnit: 'buc'),
    'lime': ReferencePriceEntry(priceRon: 1.99, refQty: 1, refUnit: 'buc'),
    'avocado': ReferencePriceEntry(priceRon: 6.49, refQty: 1, refUnit: 'buc'),
    'banane': ReferencePriceEntry(priceRon: 1.35, refQty: 1, refUnit: 'buc'),
    'mere': ReferencePriceEntry(priceRon: 1.10, refQty: 1, refUnit: 'buc'),
    'pere': ReferencePriceEntry(priceRon: 1.80, refQty: 1, refUnit: 'buc'),
    'portocale': ReferencePriceEntry(priceRon: 1.60, refQty: 1, refUnit: 'buc'),
    'kiwi': ReferencePriceEntry(priceRon: 1.80, refQty: 1, refUnit: 'buc'),
    'afine': ReferencePriceEntry(priceRon: 8.99, refQty: 125, refUnit: 'g'),
    'capsuni': ReferencePriceEntry(priceRon: 9.99, refQty: 250, refUnit: 'g'),
    'zmeura': ReferencePriceEntry(priceRon: 10.99, refQty: 125, refUnit: 'g'),

    // ---- Congelate ----
    'mazare congelata': ReferencePriceEntry(priceRon: 6.99, refQty: 450, refUnit: 'g'),
    'fasole verde congelata': ReferencePriceEntry(priceRon: 6.99, refQty: 450, refUnit: 'g'),
    'amestec legume mexicane': ReferencePriceEntry(priceRon: 7.49, refQty: 450, refUnit: 'g'),
    'fructe de padure congelate': ReferencePriceEntry(priceRon: 11.99, refQty: 450, refUnit: 'g'),

    // ---- Conserve & Băcănie ----
    'pasata de rosii': ReferencePriceEntry(priceRon: 5.49, refQty: 500, refUnit: 'ml'),
    'rosii cuburi conserva': ReferencePriceEntry(priceRon: 4.99, refQty: 400, refUnit: 'g'),
    'fasole rosie conserva': ReferencePriceEntry(priceRon: 4.79, refQty: 400, refUnit: 'g'),
    'fasole neagra conserva': ReferencePriceEntry(priceRon: 4.99, refQty: 400, refUnit: 'g'),
    'fasole alba conserva': ReferencePriceEntry(priceRon: 4.79, refQty: 400, refUnit: 'g'),
    'naut conserva': ReferencePriceEntry(priceRon: 4.99, refQty: 400, refUnit: 'g'),
    'porumb conserva': ReferencePriceEntry(priceRon: 4.49, refQty: 340, refUnit: 'g'),
    'lapte de cocos conserva': ReferencePriceEntry(priceRon: 8.99, refQty: 400, refUnit: 'ml'),
    'castraveti murati': ReferencePriceEntry(priceRon: 8.99, refQty: 500, refUnit: 'g'),
    'masline kalamata': ReferencePriceEntry(priceRon: 9.99, refQty: 200, refUnit: 'g'),
    'humus': ReferencePriceEntry(priceRon: 7.99, refQty: 200, refUnit: 'g'),
    'pesto de busuioc': ReferencePriceEntry(priceRon: 9.99, refQty: 190, refUnit: 'g'),
    'zacusca': ReferencePriceEntry(priceRon: 9.99, refQty: 300, refUnit: 'g'),
    'salata de vinete': ReferencePriceEntry(priceRon: 9.99, refQty: 250, refUnit: 'g'),
    'gem de fructe': ReferencePriceEntry(priceRon: 9.99, refQty: 350, refUnit: 'g'),
    'unt de arahide': ReferencePriceEntry(priceRon: 12.99, refQty: 350, refUnit: 'g'),
    'nuci': ReferencePriceEntry(priceRon: 14.99, refQty: 200, refUnit: 'g'),
    'migdale': ReferencePriceEntry(priceRon: 14.99, refQty: 200, refUnit: 'g'),
    'seminte de chia': ReferencePriceEntry(priceRon: 9.99, refQty: 200, refUnit: 'g'),
    'seminte de dovleac': ReferencePriceEntry(priceRon: 9.99, refQty: 200, refUnit: 'g'),
    'seminte de in': ReferencePriceEntry(priceRon: 5.99, refQty: 200, refUnit: 'g'),
    'curmale fara samburi': ReferencePriceEntry(priceRon: 9.99, refQty: 200, refUnit: 'g'),
    'merisoare uscate': ReferencePriceEntry(priceRon: 9.99, refQty: 200, refUnit: 'g'),
    'ciocolata neagra': ReferencePriceEntry(priceRon: 7.99, refQty: 100, refUnit: 'g'),

    // ---- Băuturi ----
    'bors': ReferencePriceEntry(priceRon: 4.99, refQty: 1000, refUnit: 'ml'),
    'bautura de migdale': ReferencePriceEntry(priceRon: 8.99, refQty: 1000, refUnit: 'ml'),
    'bautura de ovaz': ReferencePriceEntry(priceRon: 8.49, refQty: 1000, refUnit: 'ml'),
    'bautura de soia': ReferencePriceEntry(priceRon: 7.49, refQty: 1000, refUnit: 'ml'),
    'supa baza de legume': ReferencePriceEntry(priceRon: 6.99, refQty: 1000, refUnit: 'ml'),

    // ---- Suplimente ----
    'pudra proteica': ReferencePriceEntry(priceRon: 95.00, refQty: 900, refUnit: 'g'),

    // ---- Bază de cămară (Condimente, uleiuri, sosuri — vândute la sticlă / borcan) ----
    'ulei de masline': ReferencePriceEntry(priceRon: 29.99, refQty: 1, refUnit: 'sticla', isPantryStaple: true),
    'ulei de floarea-soarelui': ReferencePriceEntry(priceRon: 8.49, refQty: 1, refUnit: 'sticla', isPantryStaple: true),
    'ulei de susan': ReferencePriceEntry(priceRon: 14.99, refQty: 1, refUnit: 'sticla', isPantryStaple: true),
    'sos de soia': ReferencePriceEntry(priceRon: 9.99, refQty: 1, refUnit: 'sticla', isPantryStaple: true),
    'otet balsamic': ReferencePriceEntry(priceRon: 11.99, refQty: 1, refUnit: 'sticla', isPantryStaple: true),
    'esenta de vanilie': ReferencePriceEntry(priceRon: 5.99, refQty: 1, refUnit: 'sticla', isPantryStaple: true),
    'mustar': ReferencePriceEntry(priceRon: 5.49, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'miere': ReferencePriceEntry(priceRon: 16.99, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'pasta de tomate': ReferencePriceEntry(priceRon: 5.99, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'hrean ras': ReferencePriceEntry(priceRon: 6.49, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'sare': ReferencePriceEntry(priceRon: 3.49, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'piper negru': ReferencePriceEntry(priceRon: 6.99, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'boia dulce': ReferencePriceEntry(priceRon: 5.49, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'boia afumata': ReferencePriceEntry(priceRon: 6.49, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'chimion macinat': ReferencePriceEntry(priceRon: 5.99, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'cimbru uscat': ReferencePriceEntry(priceRon: 4.99, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'oregano uscat': ReferencePriceEntry(priceRon: 4.99, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'rozmarin': ReferencePriceEntry(priceRon: 5.49, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'tarhon': ReferencePriceEntry(priceRon: 5.49, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'foi de dafin': ReferencePriceEntry(priceRon: 4.49, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'scortisoara': ReferencePriceEntry(priceRon: 5.49, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'turmeric': ReferencePriceEntry(priceRon: 5.99, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'pudra de curry': ReferencePriceEntry(priceRon: 5.99, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'fulgi de chili': ReferencePriceEntry(priceRon: 5.99, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'zahar': ReferencePriceEntry(priceRon: 5.49, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'praf de copt': ReferencePriceEntry(priceRon: 3.49, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'cacao pudra': ReferencePriceEntry(priceRon: 8.99, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
    'seminte de susan': ReferencePriceEntry(priceRon: 6.99, refQty: 1, refUnit: 'borcan', isPantryStaple: true),
  };

  /// Caută prețul orientativ după numele ingredientului (normalizat fără diacritice).
  static ReferencePriceEntry? lookup(String nameOrNormalized) {
    final norm = normalizeRo(nameOrNormalized);
    final exact = byNormalizedName[norm];
    if (exact != null) return exact;
    // Potrivire parțială sigură pentru variante apropiate introduse manual
    for (final entry in byNormalizedName.entries) {
      if (norm.contains(entry.key) || entry.key.contains(norm)) {
        return entry.value;
      }
    }
    return null;
  }
}
