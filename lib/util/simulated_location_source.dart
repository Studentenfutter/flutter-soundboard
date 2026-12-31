import 'geo.dart';
import 'location_source.dart';

/// A walk through the zoo, to try the app somewhere else.
class SimulatedLocationSource implements LocationSource {
  static const _METERS_PER_STEP = 12;

  // Main entrance, farm, hippos, lemurs, rhinos, penguins, elephants, great apes, leopards, tigers, South America house,
  // cheetahs, meerkats
  static const _WALK = [
    GeoPoint(50.95822, 6.97303),
    GeoPoint(50.95870, 6.97325),
    GeoPoint(50.95960, 6.97370),
    GeoPoint(50.96045, 6.97440),
    GeoPoint(50.96190, 6.97515),
    GeoPoint(50.96245, 6.97630),
    GeoPoint(50.96245, 6.97790),
    GeoPoint(50.96300, 6.97960),
    GeoPoint(50.96205, 6.97890),
    GeoPoint(50.96150, 6.97800),
    GeoPoint(50.96050, 6.97710),
    GeoPoint(50.95965, 6.97510),
    GeoPoint(50.95865, 6.97470),
  ];

  const SimulatedLocationSource();

  @override
  Future<LocationAccess> access({required bool ask}) async => LocationAccess.granted;

  @override
  Stream<UserPosition> positions() async* {
    while (true) {
      for (var i = 0; i < _WALK.length; i++) {
        final from = _WALK[i];
        final to = _WALK[(i + 1) % _WALK.length];
        final steps = Enclosure('', [to]).distanceTo(from) ~/ _METERS_PER_STEP + 1;

        for (var step = 0; step < steps; step++) {
          final point = GeoPoint(
            from.latitude + (to.latitude - from.latitude) * step / steps,
            from.longitude + (to.longitude - from.longitude) * step / steps,
          );
          yield UserPosition(point, 5);
          await Future<void>.delayed(const Duration(seconds: 2));
        }
      }
    }
  }

  @override
  bool get hasSettings => false;

  @override
  Future<void> openSettings(LocationAccess access) async {}
}
