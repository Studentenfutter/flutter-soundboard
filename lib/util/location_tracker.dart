import 'dart:async';

import 'package:flutter/foundation.dart';

import 'location_source.dart';

/// Follows the position of the user while it is needed, and notifies about every change.
class LocationTracker extends ChangeNotifier {
  final LocationSource source;

  LocationAccess? _access;
  UserPosition? _position;
  StreamSubscription<UserPosition>? _subscription;
  bool _asked = false;

  /// Changes with every start and stop, so that a start that is no longer wanted can be recognised
  Object? _run;

  LocationTracker(this.source);

  /// Null as long as it isn't known yet.
  LocationAccess? get access => _access;

  /// The last known position. Null if there is none, or if it may no longer be used.
  UserPosition? get position => _access == LocationAccess.granted ? _position : null;

  /// Only asks for permission the first time, or if the user explicitly wants to be asked ([ask]).
  Future<void> start({bool ask = false}) async {
    if (_run != null && !ask) return;
    await stop();
    final run = _run = Object();

    LocationAccess access;
    try {
      access = await source.access(ask: ask || !_asked);
    } on Exception {
      access = LocationAccess.denied;
    }
    _asked = true;
    if (_run != run) return;

    _access = access;
    if (access == LocationAccess.granted) {
      _subscription = source.positions().listen(_positionChanged, onError: _failed);
    } else {
      _run = null;
    }
    notifyListeners();
  }

  Future<void> stop() async {
    _run = null;
    final subscription = _subscription;
    _subscription = null;
    await subscription?.cancel();
  }

  void _positionChanged(UserPosition position) {
    _position = position;
    notifyListeners();
  }

  void _failed(Object error) {
    // Anything else is temporary, for example no reception. The stream continues afterwards.
    if (error is! LocationLost) return;

    unawaited(stop());
    _position = null;
    _access = error.access;
    notifyListeners();
  }
}
