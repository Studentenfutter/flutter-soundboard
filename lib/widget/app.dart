import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pocket_scat/util/globals.dart';
import 'package:pocket_scat/util/quote.dart';
import 'package:pocket_scat/util/sort_order.dart';

import 'searchable_quotes.dart';

class App extends StatelessWidget {
  final List<Quote> allQuotes;
  final List<Quote> affen;
  final List<Quote> clemenshof;
  final List<Quote> katzen;
  final List<Quote> quiz;

  const App({
    super.key,
    required this.allQuotes,
    required this.affen,
    required this.clemenshof,
    required this.katzen,
    required this.quiz,
  });

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: APP_NAME,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.green,
        primary: Colors.green.shade700,
        onPrimary: Colors.white,
        secondary: Colors.green.shade700,
        onSecondary: Colors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        titleSpacing: 0,
        titleTextStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.white),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
    ),
    home: MyTabs(allQuotes: allQuotes, affen: affen, clemenshof: clemenshof, katzen: katzen, quiz: quiz),
  );

  PlayerState getAudioPlayerState() => getPlaybackState();
  Quote? getQuoteCurrentlyBeingShared() => quoteBeingShared;
}

class MyTabs extends StatefulWidget {
  final List<Quote> allQuotes;
  final List<Quote> affen;
  final List<Quote> clemenshof;
  final List<Quote> katzen;
  final List<Quote> quiz;

  const MyTabs({
    super.key,
    required this.allQuotes,
    required this.affen,
    required this.clemenshof,
    required this.katzen,
    required this.quiz,
  });

  @override
  State<MyTabs> createState() => _MyTabsState();
}

class _MyTabsState extends State<MyTabs> {
  SortOrder _order = SortOrder.closestFirst;

  // Don't use the battery for the location while the app isn't visible
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: locationTracker.start, onHide: locationTracker.stop);
    unawaited(locationTracker.start());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    unawaited(locationTracker.stop());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DefaultTabController(
    animationDuration: Duration.zero,
    length: 5,
    child: Scaffold(
      bottomNavigationBar: const Material(
        elevation: 8,
        child: SafeArea(
          top: false,
          child: TabBar(
            labelPadding: EdgeInsets.zero,
            labelStyle: TextStyle(fontSize: 12),
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Alles'),
              Tab(icon: Icon(Icons.spa), text: 'Affen'),
              Tab(icon: Icon(Icons.cruelty_free), text: 'Clemenshof'),
              Tab(icon: Icon(Icons.pets), text: 'Katzen'),
              Tab(icon: Icon(Icons.question_mark), text: 'Quiz'),
            ],
          ),
        ),
      ),
      body: TabBarView(
        children: [
          for (final quotes in [widget.allQuotes, widget.affen, widget.clemenshof, widget.katzen, widget.quiz])
            SearchableQuotes(quotes, order: _order, onOrderChanged: (order) => setState(() => _order = order)),
        ],
      ),
    ),
  );
}
