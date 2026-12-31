import 'package:material_ui/material_ui.dart';
import 'package:pocket_scat/util/geo.dart';
import 'package:pocket_scat/util/globals.dart';
import 'package:pocket_scat/util/location_source.dart';
import 'package:pocket_scat/util/simulated_location_source.dart';

const _INACCURATE_METERS = 50;

/// Tells the user why there are no or only inaccurate distances, and how to change that. Usually empty.
class LocationHint extends StatelessWidget {
  const LocationHint({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: locationTracker,
    builder: (context, _) {
      final (text, button, action) = _content();
      if (text == null) return const SizedBox.shrink();

      return Material(
        color: Theme.of(context).colorScheme.secondaryContainer,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              const Icon(Icons.location_on, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(text)),
              ),
              if (button != null) TextButton(onPressed: action, child: Text(button)),
            ],
          ),
        ),
      );
    },
  );

  (String?, String?, VoidCallback?) _content() {
    final position = locationTracker.position;
    final access = locationTracker.access;

    return switch (access) {
      LocationAccess.denied => (
        'Mit deinem Standort stehen die Tiere in deiner Nähe oben.',
        'Erlauben',
        () => locationTracker.start(ask: true),
      ),
      LocationAccess.deniedForever || LocationAccess.switchedOff when !locationTracker.source.hasSettings => (
        'Auf dieser Seite ist der Standort nicht freigegeben.',
        null,
        null,
      ),
      LocationAccess.deniedForever => (
        'Mit deinem Standort stehen die Tiere in deiner Nähe oben.',
        'Einstellungen',
        () => locationTracker.source.openSettings(access!),
      ),
      LocationAccess.switchedOff => (
        'Der Standort ist ausgeschaltet.',
        'Einschalten',
        () => locationTracker.source.openSettings(access!),
      ),
      _ when position == null => ('Dein Standort wird gesucht …', null, null),
      _ when locationTracker.source is SimulatedLocationSource => ('Vorschau: simulierter Rundgang im Zoo', null, null),
      _ when position.accuracy > _INACCURATE_METERS => (
        'Dein Standort ist gerade nur auf ${formatMeters(position.accuracy)} genau.',
        null,
        null,
      ),
      _ => (null, null, null),
    };
  }
}
