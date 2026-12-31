import 'quote.dart';

enum SortOrder { closestFirst, alphabetical }

List<Quote> sortedByName(Iterable<Quote> quotes) =>
    quotes.toList()..sort((a, b) => _sortKey(a.name).compareTo(_sortKey(b.name)));

/// Umlauts are sorted like the letters they are based on, as in a German dictionary.
String _sortKey(String name) =>
    name.toLowerCase().replaceAll('ä', 'a').replaceAll('ö', 'o').replaceAll('ü', 'u').replaceAll('ß', 'ss');
