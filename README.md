# MasaMea — Planificator de mese offline-first (pentru Lidl)

Aplicație mobilă Flutter 100% gratuită, fără cont, fără abonament, fără reclame și fără backend. Toate datele sunt stocate local în SQLite (`drift`).

## Funcționalități
- **Onboarding complet** (editabil oricând din Setări): număr persoane, 8 tipuri de dietă (inclusiv post ortodox, vegan, fără gluten, fără lactoză, low-carb), alergeni + ingrediente excluse, mese planificate, timp maxim/zi, buget săptămânal în lei, bucătării & ingrediente preferate/nepreferate.
- **Bibliotecă cu 172 rețete în română** (românești & internaționale, ingrediente accesibile la Lidl): căutare fără diacritice, filtre, sortare, favorite, rating 1–5 stele, „Nu mai vreau”, creare/editare rețete proprii, import local din URL (`schema.org/Recipe` JSON-LD) și text lipit, scalare porții, **Mod „Gătește”** (ecran aprins, font mare, cronometre integrate, bifare ingrediente).
- **Planner săptămânal inteligent**: generare pe 7 zile fără repetiții, variere proteine & bucătării, reutilizare ingrediente anti-risipă, **Mod Meal Prep / Resturi**, vizualizare săptămânală + pe zi, Swap cu sugestii, Lock, Drag & Drop, „Masă în oraș / fără gătit”, navigare și copiere între săptămâni.
- **Listă de cumpărături pe cele 12 raioane Lidl**: unificare și conversii unități, scădere automată din cămară, Mod Magazin cu font mare, prețuri manuale memorate + comparație cu bugetul, buton „Verifică ofertele Lidl” (`lidl.ro/oferte`), filtru pe zile / „doar azi”, partajare text & export PDF, transfer „Am cumpărat → Cămară”.
- **Cămară & Nutriție & Istoric**: monitorizare expirări, „Ce pot găti acum?” cu prioritate pentru produsele aproape expirate, grafic caloric și macro zilnic/săptămânal cu obiective personalizabile, istoric rețete gătite.
- **Notificări locale & Backup JSON**: remindere locale (planificare duminică, congelator, cumpărături, expirări), export/import backup JSON compatibil cu **iCloud Drive / Fișiere**, mod Deschis/Întunecat.

---

## Rulare rapidă (dezvoltare & teste)

```bash
flutter pub get
dart run build_runner build
flutter test
flutter run -d chrome --web-port 8080
```

---

## Rulare pe iOS Simulator (macOS + Xcode)

> Compilarea nativă pentru iOS necesită macOS cu **Xcode** (gratuit din Mac App Store).

1. Instalează Xcode din App Store, apoi deschide-l o dată pentru a accepta licența și rulează în Terminal:
   ```bash
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   ```
2. Instalează Flutter SDK pe Mac (sau `brew install --cask flutter`) și CocoaPods (`brew install cocoapods`).
3. Clonează/copiază folderul proiectului `aplicatie-mancare`, apoi rulează:
   ```bash
   cd aplicatie-mancare
   flutter pub get
   cd ios && pod install && cd ..
   ```
4. Pornește simulatorul iOS:
   ```bash
   open -a Simulator
   flutter run
   ```

---

## Instalare pe iPhone-ul tău (gratuit, fără cont Apple Developer plătit)

1. Conectează iPhone-ul prin cablu USB la Mac și apasă **Trust / Încredere** pe telefon.
2. Activează **Developer Mode** pe iPhone: *Configurări → Intimitate și securitate → Mod Dezvoltator* (necesită restart telefon).
3. Deschide proiectul în Xcode:
   ```bash
   open ios/Runner.xcworkspace
   ```
4. În Xcode:
   - Selectează target-ul **Runner** → tab-ul **Signing & Capabilities**.
   - Bifează **Automatically manage signing**.
   - La **Team**, adaugă contul tău gratuit Apple ID (*Xcode → Settings → Accounts → +*).
   - Schimbă **Bundle Identifier** într-un nume unic personal (ex. `ro.numeleTau.masamea`).
5. Alege iPhone-ul tău în bara de sus a Xcode și apasă **Run (▶)** — sau rulează în terminal:
   ```bash
   flutter run --release -d <id-iphone>
   ```
6. La prima lansare pe iPhone (cu cont Apple ID gratuit): *Configurări → General → VPN și gestionare dispozitiv → Apple Development → Acordă încredere*.

> **Notă (cont Apple gratuit)**: aplicațiile semnate cu Apple ID gratuit expiră la 7 zile și se re-semnează în 10 secunde reconectând telefonul (datele SQLite rămân intacte). Dacă nu ai Mac, poți construi un `.ipa` cu un workflow gratuit GitHub Actions (`macos-latest`) + Sideloadly / AltStore.
