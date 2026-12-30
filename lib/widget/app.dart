import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pocket_scat/util/globals.dart';
import 'package:pocket_scat/util/quote.dart';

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

class MyTabs extends StatelessWidget {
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
          SearchableQuotes(allQuotes, closestFirst: true),
          SearchableQuotes(affen),
          SearchableQuotes(clemenshof),
          SearchableQuotes(katzen),
          SearchableQuotes(quiz),
        ],
      ),
    ),
  );
}
