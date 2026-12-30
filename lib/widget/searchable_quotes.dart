import 'package:material_ui/material_ui.dart';
import 'package:pocket_scat/util/globals.dart';
import 'package:pocket_scat/util/quote.dart';

import 'quote_button.dart';
import 'random_quote_dialog.dart';

const _INFO_TEXT = '''
Die App enthält alle Tierstimmen, die in unterschiedlichen Programmen eingesetzt werden. In der unteren Leiste kann das Programm ausgewählt werden.

Ein kurzes tippen auf den Button spielt die jeweilige Tierstimme ab. In der oberen Leiste kann nach Tieren gesucht werden, indem du auf die Lupe drückst.

Bei Tieren mit Listen-Symbol kannst du zwischen mehreren Lautarten wählen.

Der Zufalls-Button spielt eine zufällige Tierstimme ab. Mit „Auflösen“ erfährst du, welches Tier es war.

Für Fragen, Fehler, Vorschläge oder falls du die App auf deinem eigenen Android-Telefon installieren möchtest melde dich bitte bei Florian Feix.

Bildquelle: pixabay.com (Public Domain)
Soundquellen: Tierstimmenarchiv - Museum für Naturkunde Berlin (CC BY-NC-SA und CC BY-SA)
Lautarten der Orang-Utans nach: orangutan.de

Letztes Update: 30.12.2026 | Version: 3.3.0 | Entwickler: Florian Feix''';

class SearchableQuotes extends StatefulWidget {
  final List<Quote> allQuotes;

  const SearchableQuotes(this.allQuotes, {super.key});

  @override
  State<SearchableQuotes> createState() => _SearchableQuotesState();
}

class _SearchableQuotesState extends State<SearchableQuotes> {
  final TextEditingController _filter = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  bool _searching = false;

  List<Quote> get _filteredQuotes => widget.allQuotes.where((q) => q.containsSearchTerm(_filter.text)).toList();

  @override
  void dispose() {
    _filter.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final quotes = _filteredQuotes;

    return Scaffold(
      appBar: AppBar(
        title: _buildTitle(quotes.length),
        leading: IconButton(
          icon: Icon(_searching ? Icons.close : Icons.search, semanticLabel: _searching ? 'Suche abbrechen' : 'Suchen'),
          onPressed: _searchPressed,
        ),
        actions: [
          IconButton(
            tooltip: 'Zufällige Tierstimme',
            onPressed: quotes.isEmpty ? null : () => _randomPressed(quotes),
            icon: const Icon(Icons.shuffle),
          ),
          IconButton(tooltip: 'Info', onPressed: _infoPressed, icon: const Icon(Icons.info_outline)),
        ],
      ),
      body: GridView.count(
        crossAxisCount: _computeColumnCount(context),
        childAspectRatio: 1,
        padding: EdgeInsets.zero,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: quotes.map(QuoteButton.new).toList(),
      ),
      floatingActionButton: const FloatingActionButton(
        tooltip: 'Sound anhalten',
        onPressed: stopPlayback,
        child: Icon(Icons.pause),
      ),
    );
  }

  Widget _buildTitle(int resultCount) {
    if (!_searching) return const Text(APP_NAME);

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
