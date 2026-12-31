import 'package:material_ui/material_ui.dart';
import 'package:pocket_scat/util/distances.dart';
import 'package:pocket_scat/util/globals.dart';
import 'package:pocket_scat/util/quote.dart';
import 'package:pocket_scat/util/sort_order.dart';

import 'location_hint.dart';
import 'quote_button.dart';
import 'random_quote_dialog.dart';

const _INFO_TEXT = '''
Die App enthält alle Tierstimmen, die in unterschiedlichen Programmen eingesetzt werden. In der unteren Leiste kann das Programm ausgewählt werden.

Ein kurzes tippen auf den Button spielt die jeweilige Tierstimme ab. In der oberen Leiste kann nach Tieren gesucht werden, indem du auf die Lupe drückst.

Die Tiere in deiner Nähe stehen oben. Mit dem Button „AZ“ in der oberen Leiste sortierst du alphabetisch, mit dem Pfeil wieder nach Nähe. Die Entfernung gilt bis zum Rand des Geheges in Luftlinie. Dein Standort bleibt auf deinem Gerät.

Bei Tieren mit Listen-Symbol kannst du zwischen mehreren Lautarten wählen.

Der Zufalls-Button spielt eine zufällige Tierstimme ab. Mit „Auflösen“ erfährst du, welches Tier es war.

Für Fragen, Fehler, Vorschläge oder falls du die App auf deinem eigenen Android-Telefon installieren möchtest melde dich bitte bei Florian Feix.

Bildquelle: pixabay.com (Public Domain)
Soundquellen: Tierstimmenarchiv - Museum für Naturkunde Berlin (CC BY-NC-SA und CC BY-SA)
Lautarten der Orang-Utans nach: orangutan.de
Lage der Gehege: © OpenStreetMap-Mitwirkende (ODbL, openstreetmap.org/copyright)

Letztes Update: 31.12.2026 | Version: 3.5.0 | Entwickler: Florian Feix''';

class SearchableQuotes extends StatefulWidget {
  final List<Quote> allQuotes;

  final SortOrder order;
  final ValueChanged<SortOrder> onOrderChanged;

  const SearchableQuotes(this.allQuotes, {super.key, required this.order, required this.onOrderChanged});

  @override
  State<SearchableQuotes> createState() => _SearchableQuotesState();
}

class _SearchableQuotesState extends State<SearchableQuotes> {
  final TextEditingController _filter = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final ScrollController _scroll = ScrollController();

  bool _searching = false;

  List<Quote> get _filteredQuotes => widget.allQuotes.where((q) => q.containsSearchTerm(_filter.text)).toList();

  @override
  void initState() {
    super.initState();
    locationTracker.addListener(_locationChanged);
  }

  void _locationChanged() => setState(() {});

  @override
  void dispose() {
    locationTracker.removeListener(_locationChanged);
    _scroll.dispose();
    _filter.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final closestFirst = widget.order == SortOrder.closestFirst;
    final distances = distancesTo(_filteredQuotes, locationTracker.position?.point);
    final quotes = closestFirst ? distances.keys.toList() : sortedByName(distances.keys);

    return Scaffold(
      appBar: AppBar(
        title: _buildTitle(quotes.length),
        leading: IconButton(
          icon: Icon(_searching ? Icons.close : Icons.search, semanticLabel: _searching ? 'Suche abbrechen' : 'Suchen'),
          onPressed: _searchPressed,
        ),
        actions: [
          IconButton(
            tooltip: closestFirst ? 'Alphabetisch sortieren' : 'Nach Nähe sortieren',
            onPressed: _sortPressed,
            icon: Icon(closestFirst ? Icons.sort_by_alpha : Icons.near_me),
          ),
          IconButton(
            tooltip: 'Zufällige Tierstimme',
            onPressed: quotes.isEmpty ? null : () => _randomPressed(quotes),
            icon: const Icon(Icons.shuffle),
          ),
          IconButton(tooltip: 'Info', onPressed: _infoPressed, icon: const Icon(Icons.info_outline)),
        ],
      ),
      body: Column(
        children: [
          if (closestFirst) const LocationHint(),
          Expanded(
            child: GridView.count(
              controller: _scroll,
              crossAxisCount: _computeColumnCount(context),
              childAspectRatio: 1,
              padding: EdgeInsets.zero,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              children: [
                for (final quote in quotes) QuoteButton(quote, key: ValueKey(quote), distance: distances[quote]),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: const FloatingActionButton(
        tooltip: 'Sound anhalten',
        onPressed: stopPlayback,
        child: Icon(Icons.pause),
      ),
    );
  }

  Widget _buildTitle(int resultCount) {
    if (!_searching) return const FittedBox(fit: BoxFit.scaleDown, child: Text(APP_NAME));

    return TextField(
      controller: _filter,
      focusNode: _searchFocus,
      onChanged: (_) => setState(() {}),
      cursorColor: Colors.white,
      decoration: InputDecoration(
        hintText: 'Suchen...',
        hintStyle: const TextStyle(color: Colors.white70),
        suffixText: '$resultCount',
        suffixStyle: const TextStyle(color: Colors.white70),
        border: InputBorder.none,
      ),
      style: const TextStyle(color: Colors.white),
    );
  }

  int _computeColumnCount(BuildContext context) => (MediaQuery.sizeOf(context).width ~/ 150).clamp(1, 100);

  void _searchPressed() {
    setState(() {
      _searching = !_searching;
      if (_searching) {
        _searchFocus.requestFocus();
      } else {
        _filter.clear();
        _searchFocus.unfocus();
      }
    });
  }

  void _sortPressed() {
    if (_scroll.hasClients) _scroll.jumpTo(0);
    widget.onOrderChanged(widget.order == SortOrder.closestFirst ? SortOrder.alphabetical : SortOrder.closestFirst);
  }

  Future<void> _randomPressed(List<Quote> quotes) =>
      showDialog<void>(context: context, builder: (_) => RandomQuoteDialog(quotes));

  Future<void> _infoPressed() => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: const Text('Kölner Zoo Soundboard - Erklärung'),
      content: const Text(_INFO_TEXT),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Schließen'))],
    ),
  );
}
