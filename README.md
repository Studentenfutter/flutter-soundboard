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

Use `Quote.withVariants` to give an animal a menu with several sounds instead of a single one, see `ORANG_UTAN` in `lib/util/quotes_list.dart`.

## Sound sources

All sounds are from the [Tierstimmenarchiv](https://suche.tierstimmenarchiv.de/) of the Museum für Naturkunde Berlin. These were cut to length, high-pass filtered and faded, except for `Orang_Utan_Schreien.mp3`, which was already part of the app:

| File | Recording | Recordist | Archive's description | Licence |
| --- | --- | --- | --- | --- |
| `Orang_Utan_Long_Call.mp3` | TSA:Pongo_pygmaeus_S_1274_2_1 | Michael Schröpel | "Adultes Männchen (18 Jahre) [...] Brüllstöße [...] Grollen" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Orang_Utan_Grollen.mp3` | TSA:Pongo_pygmaeus_S_1274_1_1 | Michael Schröpel | "Adultes Männchen (18 Jahre) [...] im Grollen" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Orang_Utan_Lippengeraeusche.mp3` | TSA:Pongo_pygmaeus_V_1978_4_1 | Günter Tembrock | "Weibchen: Lippengeräusche von 'Bini'" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |
| `Orang_Utan_Schreien.mp3` | TSA:Pongo_pygmaeus_S_1150_14_1 | Dagmar Altmann | "1-jähriger Orang - Schreien und Wimmern" | [CC BY-NC-SA 3.0 DE](https://creativecommons.org/licenses/by-nc-sa/3.0/de/) |
| `Erdmaennchen.mp3` | TSA:Suricata_suricatta_V_2089_10_1 | Günter Tembrock | "Männchen: Kurzlaute [...]" | [CC BY-SA 3.0 DE](https://creativecommons.org/licenses/by-sa/3.0/de/) |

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
