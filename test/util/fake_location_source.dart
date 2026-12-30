import 'dart:async';

import 'package:pocket_scat/util/geo.dart';
import 'package:pocket_scat/util/location_source.dart';

class FakeLocationSource implements LocationSource {
  LocationAccess result;
  final List<bool> asked = [];
  final List<LocationAccess> openedSettings = [];
  final StreamController<UserPosition> controller = StreamController.broadcast();

  @override
  bool hasSettings = true;

  FakeLocationSource(this.result);

  bool get isUsed => controller.hasListener;

  void moveTo(double latitude, double longitude, {double accuracy = 5}) =>
      controller.add(UserPosition(GeoPoint(latitude, longitude), accuracy));

  @override
  Future<LocationAccess> access({required bool ask}) async {
    asked.add(ask);
    return result;
  }

  @override
  Stream<UserPosition> positions() => controller.stream;

  @override
  Future<void> openSettings(LocationAccess access) async => openedSettings.add(access);
}
