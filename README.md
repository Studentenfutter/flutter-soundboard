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
