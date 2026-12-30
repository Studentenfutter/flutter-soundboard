import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

import 'geo.dart';

enum LocationAccess { granted, denied, deniedForever, switchedOff }

class UserPosition {
  final GeoPoint point;

  /// The radius in meters in which the user really is.
  final double accuracy;

  const UserPosition(this.point, this.accuracy);
}

/// The position can no longer be used, for example because the user has switched it off.
class LocationLost implements Exception {
  final LocationAccess access;

  const LocationLost(this.access);
}

/// Where the position of the user comes from.
abstract interface class LocationSource {
  /// Whether the position may be used. Asks the user for permission if necessary and [ask] is set.
  Future<LocationAccess> access({required bool ask});

  /// The current position, and then every change. Fails with [LocationLost] if there won't be any more.
  Stream<UserPosition> positions();

  /// Whether [openSettings] works.
  bool get hasSettings;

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
  Stream<UserPosition> positions() =>
      Geolocator.getPositionStream(
            locationSettings: const LocationSettings(accuracy: LocationAccuracy.best, distanceFilter: 3),
          )
          .handleError(
            (_) => throw const LocationLost(LocationAccess.switchedOff),
            test: (e) => e is LocationServiceDisabledException,
          )
          .handleError(
            (_) => throw const LocationLost(LocationAccess.deniedForever),
            test: (e) => e is PermissionDeniedException,
          )
          .map((p) => UserPosition(GeoPoint(p.latitude, p.longitude), p.accuracy));

  @override
  bool get hasSettings => !kIsWeb;

  @override
  Future<void> openSettings(LocationAccess access) =>
      access == LocationAccess.switchedOff ? Geolocator.openLocationSettings() : Geolocator.openAppSettings();
}
