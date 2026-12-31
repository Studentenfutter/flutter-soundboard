import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:pocket_scat/util/distances.dart';
import 'package:pocket_scat/util/enclosures.dart';
import 'package:pocket_scat/util/geo.dart';
import 'package:pocket_scat/util/quotes_list.dart';

void main() {
  // About 70 m wide and 111 m high
  const square = Enclosure('', [
    GeoPoint(50.960, 6.970),
    GeoPoint(50.961, 6.970),
    GeoPoint(50.961, 6.971),
    GeoPoint(50.960, 6.971),
  ]);

  test('distance should be 0 inside of an enclosure', () {
    expect(square.distanceTo(const GeoPoint(50.9605, 6.9705)), 0);
  });

  test('distance should be measured to the closest edge or corner', () {
    // North, west (along the closing edge: south) and diagonally south-east
    for (final (from, closest) in [
      (const GeoPoint(50.962, 6.9705), const GeoPoint(50.961, 6.9705)),
      (const GeoPoint(50.9605, 6.968), const GeoPoint(50.9605, 6.970)),
      (const GeoPoint(50.959, 6.9705), const GeoPoint(50.960, 6.9705)),
      (const GeoPoint(50.959, 6.973), const GeoPoint(50.960, 6.971)),
    ]) {
      final expected = Geolocator.distanceBetween(from.latitude, from.longitude, closest.latitude, closest.longitude);
      expect(square.distanceTo(from), closeTo(expected, expected * 0.01));
    }
  });

  test('all enclosures should be in the zoo', () {
    for (final enclosure in ENCLOSURES.values.expand((e) => e)) {
      for (final corner in enclosure.outline) {
        expect(corner.latitude, inInclusiveRange(50.957, 50.965), reason: enclosure.name);
        expect(corner.longitude, inInclusiveRange(6.972, 6.981), reason: enclosure.name);
      }
    }
  });

  test('should sort by distance, keep the order otherwise and put unknown distances last', () {
    // In front of the great ape house
    final distances = distancesTo(ALL_QUOTES, const GeoPoint(50.96320, 6.97981));
    final names = distances.keys.map((q) => q.name).toList();

    expect(names.take(3), ['Gorilla', 'Bonobo', 'Orang-Utan']);
    expect(names.skip(names.length - 2), ['Dolchstichtaube', 'Geierperlhuhn']);
    expect(distances.values.whereType<double>(), hasLength(ALL_QUOTES.length - 2));
  });

  test('should keep the order without a position', () {
    final distances = distancesTo(ALL_QUOTES, null);
    expect(distances.keys, ALL_QUOTES);
    expect(distances.values.nonNulls, isEmpty);
  });

  test('should format meters', () {
    expect(formatMeters(0), '0 m');
    expect(formatMeters(84.6), '85 m');
    expect(formatMeters(1234), '1.234 m');
    expect(formatMeters(1234567), '1.234.567 m');
  });
}
