import 'dart:math';

class GeoPoint {
  final double latitude;
  final double longitude;

  const GeoPoint(this.latitude, this.longitude);
}

/// An enclosure or animal house.
class Enclosure {
  final String name;

  /// The corners of the area. The last one is connected to the first one.
  final List<GeoPoint> outline;

  const Enclosure(this.name, this.outline);

  /// Meters to the closest point of the enclosure, 0 inside of it.
  double distanceTo(GeoPoint position) {
    // The earth is flat enough for the size of a zoo, so calculate on a plane with the position at (0, 0)
    final corners = [for (final corner in outline) _metersFrom(position, corner)];
    var inside = false;
    var closest = double.infinity;

    for (var i = 0; i < corners.length; i++) {
      final a = corners[i];
      final b = corners[(i + 1) % corners.length];
      closest = min(closest, _distanceToLine(a, b));
      if ((a.y > 0) != (b.y > 0) && a.x + (b.x - a.x) * -a.y / (b.y - a.y) > 0) inside = !inside;
    }

    return inside ? 0 : closest;
  }
}

const _METERS_PER_DEGREE = 111195.0;

Point<double> _metersFrom(GeoPoint origin, GeoPoint point) => Point(
  (point.longitude - origin.longitude) * _METERS_PER_DEGREE * cos(origin.latitude * pi / 180),
  (point.latitude - origin.latitude) * _METERS_PER_DEGREE,
);

/// The distance from (0, 0) to the line from [a] to [b].
double _distanceToLine(Point<double> a, Point<double> b) {
  final line = b - a;
  final lengthSquared = line.x * line.x + line.y * line.y;
  if (lengthSquared == 0) return a.magnitude;

  final position = (-(a.x * line.x + a.y * line.y) / lengthSquared).clamp(0.0, 1.0);
  return (a + line * position).magnitude;
}

/// For example "85 m" or "12.345 m"
String formatMeters(double meters) =>
    '${meters.round().toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.')} m';
