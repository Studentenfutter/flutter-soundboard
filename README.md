# Flutter Soundboard

A simple soundboard app based on the work of [alyssaburlton](https://github.com/alyssaburlton/pocket-scat) with all the original features plus:

- Multiple tabs with different buttons showing
- An info button in the AppBar
- A stop button
- A quiz: the shuffle button plays a random animal sound of those returned by the current search. "Auflösen" then reveals which animal it was
- Todo: A DarkMode switch

Unlike upstream, this fork has no splash screen.

## Dev setup

The app is built with Flutter 3.50.4 (Dart 3.14.4). The version is pinned in `.tool-versions` for [asdf](https://asdf-vm.com/) and in `.github/actions/flutter-init/action.yml` for the CI. With asdf installed, run:

```bash
./init-asdf.sh
flutter pub get
```

## Data entry

If you want to fork this project to make your own custom list of quotes, then you'll need:

 - Audio clips in mp3 format, added to `assets/`
 - Images for the clips, added to `assets/images/`
     - At least one per 'source' of audio, but can add more if you want more granularity than that
     - Must be square, at least 200x200 pixels in size and in PNG format.
 - An entry per clip in `lib/util/quotes_list.dart`

To change the app icon, edit the `flutter_launcher_icons` section in `pubspec.yaml`, then run `dart run flutter_launcher_icons`.

## Several sounds for one animal

Use `Quote.withVariants` to give an animal a menu with several sounds instead of a single one, see `GORILLA` in `lib/util/quotes_list.dart`.

## Web version

The workflow `.github/workflows/pages.yml` publishes the web version of `master` at https://tldfr.de/flutter-soundboard/. The address on github.io redirects there. Browsers only provide the location over HTTPS. This requires "GitHub Actions" as source in Settings > Pages of the repository.

## Distances

The closest animals are shown first, unless the user switches to alphabetical order. `lib/util/enclosures.dart` contains the outlines of the enclosures from [OpenStreetMap](https://www.openstreetmap.org/copyright) (ODbL) and maps the animals to them. Every new animal needs an entry there.

To try this without being at the zoo, simulate a walk through it:

```bash
flutter run --dart-define=SIMULATE_LOCATION=true
```

## Sound sources

All sounds are from the [Tierstimmenarchiv](https://suche.tierstimmenarchiv.de/) of the Museum für Naturkunde Berlin. The recordings below are identified. They were cut to length, and all but the ones that had been part of the app before (`Gorilla_Weibchen`, `Bonobo`, `12_Loewenaeffchen`, `roter_vari`, `Orang_Utan_Schreien`) were also high-pass filtered, adjusted in volume and faded:

| File | Recording | Recordist | Archive's description | Licence |
| --- | --- | --- | --- | --- |
| `Orang_Utan_Long_Call.mp3` | TSA:Pongo_pygmaeus_S_1274_2_1 | Michael Schröpel | "Adultes Männchen (18 Jahre) [...] Brüllstöße [...] Grollen" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Orang_Utan_Grollen.mp3` | TSA:Pongo_pygmaeus_S_1274_1_1 | Michael Schröpel | "Adultes Männchen (18 Jahre) [...] im Grollen" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Orang_Utan_Lippengeraeusche.mp3` | TSA:Pongo_pygmaeus_V_1978_4_1 | Günter Tembrock | "Weibchen: Lippengeräusche von 'Bini'" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Orang_Utan_Schreien.mp3` | TSA:Pongo_pygmaeus_S_1150_14_1 | Dagmar Altmann | "1-jähriger Orang - Schreien und Wimmern" | [CC BY-NC-SA 3.0 DE](https://creativecommons.org/licenses/by-nc-sa/3.0/de/) |
| `Gorilla_Weibchen.mp3` | TSA:Gorilla_gorilla_S_1423_21_1 | Günter Tembrock | "Zwei Weibchen: Laute auf vertraute Person bezogen" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Gorilla_Kontaktsuche.mp3` | TSA:Gorilla_gorilla_S_1343_3_1 | Günter Tembrock | "Männliches Jungtier (ca. 3 Jahre alt): Laute bei Bestrebung zur Kontaktaufnahme zu vertrauter Person" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Gorilla_Lachen.mp3` | TSA:Gorilla_gorilla_S_1423_22_1 | Günter Tembrock | "Weibchen: rhythmische Laute 'Lachen' bei Körperkontakt mit vertrauter Person" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Gorilla_Weinen.mp3` | TSA:Gorilla_gorilla_S_1009_1_1 | TSA | "Junges Weibchen (Kama, 2-jährig) weint, weil es in den Käfig soll" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Bonobo.mp3` | TSA:Pan_paniscus_V_1988_4_2 | Günter Tembrock | "Laute überwiegend vom Männchen 'Santi'" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Bonobo_Kreischen.mp3` | TSA:Pan_paniscus_V_1979_10_2 | Günter Tembrock | "Hauptszenen (Futter) subdominantes Männchen gegen dominantes Männchen (sehr laut)" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Bonobo_Spiel.mp3` | TSA:Pan_paniscus_V_1749_16_2 | Günter Tembrock | "Laute beim Kontaktspiel (längere Strecke), diverse auch rhythmische Lautformen" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `12_Loewenaeffchen.mp3` | TSA:Leontopithecus_rosalia_V_1962_9_2 | Günter Tembrock | "Laute in Gruppe (3 Tiere), auf Beobachter bezogen" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Loewenaeffchen_Reaktion.mp3` | TSA:Leontopithecus_rosalia_S_771_1_1 | Günter Tembrock | "Paar. [...] Laute provoziert durch Handbewegungen vor dem Käfig" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `roter_vari.mp3` | TSA:Varecia_rubra_S_1426_2_1 | Günter Tembrock | "Laute in Gruppe, durch hartes Aufsetzen eines Eimers ausgelöst" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Roter_Vari_Gruppenrufe.mp3` | TSA:Varecia_rubra_V_1645_14_2 | Günter Tembrock | "Rufe, erst einer dann drei" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Schwarzweisser_Vari_Paarrufe.mp3` | TSA:Varecia_variegata_V_1948_9_2 | Günter Tembrock | "Paar-Rufen" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Schwarzweisser_Vari_Gruppenrufe.mp3` | TSA:Varecia_variegata_V_1895_16_2 | Günter Tembrock | "Gruppenrufe (6 Tiere)" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Erdmaennchen.mp3` | TSA:Suricata_suricatta_V_2089_10_1 | Günter Tembrock | "Männchen: Kurzlaute [...]" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |

## Signing

Android only installs an update if it is signed with the same key as the installed app. The releases since v3.1.0 are signed with the key whose certificate has this SHA-256 fingerprint:

```
84:D6:1F:23:71:67:C0:42:BC:FF:9B:17:72:A8:A3:11:DB:6C:D3:EC:AD:14:09:8E:F2:23:7E:3C:4C:D1:9A:C8
```

The key is not in this repository and must never be committed. To build a release, copy `soundboard-release.jks` and `key.properties` from the backup to `android/`, where git ignores them. Then run `flutter build apk --release`, and compare the fingerprint of the result:

```bash
"$ANDROID_HOME"/build-tools/<version>/apksigner verify --print-certs build/app/outputs/flutter-apk/app-release.apk
```

Without these files the APK is signed with the local debug key and can't update an installed release.

## Audio normalisation

The app is a lot more user-friendly if you normalise the various audio clips, so they play at a similar volume. To do this, install the [normalize-audio](http://manpages.ubuntu.com/manpages/bionic/man1/normalize-audio.1.html) package, then run:

```bash
./scripts/normalise_audio.sh
```

## Tests

```bash
dart format --set-exit-if-changed .
flutter analyze
flutter test
```

To run the integration tests, start up an emulator and then run:

```bash
flutter test integration_test
```

To regenerate the Mockito mocks (`*.mocks.dart`):

```bash
dart run build_runner build && dart format .
```
