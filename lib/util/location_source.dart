import 'package:geolocator/geolocator.dart';

import 'geo.dart';

enum LocationAccess { granted, denied, deniedForever, switchedOff }

class UserPosition {
  final GeoPoint point;

  /// The radius in meters in which the user really is.
  final double accuracy;

  const UserPosition(this.point, this.accuracy);
}

/// Where the position of the user comes from.
abstract interface class LocationSource {
  /// Whether the position may be used. Asks the user for permission if necessary and [ask] is set.
  Future<LocationAccess> access({required bool ask});

  /// The current position, and then every change.
  Stream<UserPosition> positions();

  /// Opens the settings where the user can change the given [access].
  Future<void> openSettings(LocationAccess access);
}

class DeviceLocationSource implements LocationSource {
  const DeviceLocationSource();

  @override
  Future<LocationAccess> access({required bool ask}) async {
    if (!await Geolocator.isLocationServiceEnabled()) return LocationAccess.switchedOff;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied && ask) permission = await Geolocator.requestPermission();

    return switch (permission) {
      LocationPermission.always || LocationPermission.whileInUse => LocationAccess.granted,
      LocationPermission.deniedForever => LocationAccess.deniedForever,
      LocationPermission.denied || LocationPermission.unableToDetermine => LocationAccess.denied,
    };
  }

  @override
  Stream<UserPosition> positions() => Geolocator.getPositionStream(
    locationSettings: const LocationSettings(accuracy: LocationAccuracy.best, distanceFilter: 3),
  ).map((p) => UserPosition(GeoPoint(p.latitude, p.longitude), p.accuracy));

  @override
  Future<void> openSettings(LocationAccess access) =>
      access == LocationAccess.switchedOff ? Geolocator.openLocationSettings() : Geolocator.openAppSettings();
}
