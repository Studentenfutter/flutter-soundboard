import 'dart:math';

import 'enclosures.dart';
import 'geo.dart';
import 'quote.dart';

/// The [quotes] with their distance from [position] in meters, closest first.
///
/// Quotes without a known distance are at the end, and otherwise the order is kept.
Map<Quote, double?> distancesTo(List<Quote> quotes, GeoPoint? position) {
  final entries = [for (final quote in quotes) (quote, _distance(quote, position))].indexed.toList();

  entries.sort((a, b) {
    final (indexA, (_, distanceA)) = a;
    final (indexB, (_, distanceB)) = b;
    final byDistance = (distanceA ?? double.infinity).compareTo(distanceB ?? double.infinity);
    return byDistance != 0 ? byDistance : indexA.compareTo(indexB);
  });

  return {for (final (_, (quote, distance)) in entries) quote: distance};
}

double? _distance(Quote quote, GeoPoint? position) {
  final enclosures = ENCLOSURES[quote.name] ?? const [];
  if (position == null || enclosures.isEmpty) return null;

  return enclosures.map((e) => e.distanceTo(position)).reduce(min);
}
