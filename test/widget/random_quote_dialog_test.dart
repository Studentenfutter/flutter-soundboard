import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:pocket_scat/util/globals.dart';
import 'package:pocket_scat/util/quote.dart';
import 'package:pocket_scat/util/quotes_list.dart';
import 'package:pocket_scat/widget/random_quote_dialog.dart';

import '../util/quote_test.mocks.dart';

void main() {
  late MockAudioPlayer player;

  setUp(() {
    player = MockAudioPlayer();
    audioPlayer = player;
  });

  Future<void> open(WidgetTester tester, List<Quote> quotes) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showDialog<void>(context: context, builder: (_) => RandomQuoteDialog(quotes)),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  /// The quote whose sound was played since the last call. Fails unless it was exactly one.
  Quote playedQuote() {
    final source = verify(player.play(captureAny)).captured.single as AssetSource;
    return ALL_QUOTES.expand((q) => q.playable).singleWhere((q) => '${q.filename}.mp3' == source.path);
  }

  Finder image(Quote quote) => find.byWidgetPredicate((w) => w is Image && w.image == quote.getImage());

  testWidgets('should play a sound but not give away the animal', (tester) async {
    await open(tester, ALL_QUOTES);
    final quote = playedQuote();

    expect(find.text('Welches Tier ist das?'), findsOneWidget);
    expect(find.text(quote.name), findsNothing);
    expect(image(quote), findsNothing);
  });

  testWidgets('should reveal name and image of the animal that was played', (tester) async {
    await open(tester, ALL_QUOTES);
    final quote = playedQuote();

    await tester.tap(find.text('Auflösen'));
    await tester.pump();

    expect(find.text('Auflösung'), findsOneWidget);
    expect(find.text(quote.name), findsOneWidget);
    expect(image(quote), findsOneWidget);
    expect(find.text('Auflösen'), findsNothing);
    verifyNever(player.play(any));
  });

  testWidgets('should replay the same sound without revealing it', (tester) async {
    await open(tester, ALL_QUOTES);
    final quote = playedQuote();

    await tester.tap(find.text('Nochmal anhören'));
    await tester.pump();

    expect(playedQuote(), quote);
    expect(find.text(quote.name), findsNothing);
  });

  testWidgets('next animal should be a different one and hidden again', (tester) async {
    await open(tester, ALL_QUOTES.sublist(0, 2));
    var previous = playedQuote();

    for (var i = 0; i < 10; i++) {
      await tester.tap(find.text('Auflösen'));
      await tester.pump();
      await tester.tap(find.text('Nächstes Tier'));
      await tester.pump();

      final next = playedQuote();
      expect(next, isNot(previous));
      expect(find.text(next.name), findsNothing);
      expect(find.text('Welches Tier ist das?'), findsOneWidget);
      previous = next;
    }
  });

  testWidgets('should cope with only one animal', (tester) async {
    final quote = ALL_QUOTES.firstWhere((q) => q.variants.isEmpty);
    await open(tester, [quote]);
    expect(playedQuote(), quote);

    await tester.tap(find.text('Auflösen'));
    await tester.pump();
    await tester.tap(find.text('Nächstes Tier'));
    await tester.pump();

    expect(playedQuote(), quote);
  });

  testWidgets('should play, replay and reveal the same variant', (tester) async {
    await open(tester, [ORANG_UTAN]);
    final variant = playedQuote();
    expect(ORANG_UTAN.variants, contains(variant));

    await tester.tap(find.text('Nochmal anhören'));
    await tester.pump();
    expect(playedQuote(), variant);
    expect(find.text(variant.name), findsNothing);

    await tester.tap(find.text('Auflösen'));
    await tester.pump();
    expect(find.text('Orang-Utan'), findsOneWidget);
    expect(find.text(variant.name), findsOneWidget);
  });

  testWidgets('should stop the sound when closed', (tester) async {
    await open(tester, ALL_QUOTES);
    clearInteractions(player);

    await tester.tap(find.text('Schließen'));
    await tester.pumpAndSettle();

    expect(find.byType(RandomQuoteDialog), findsNothing);
    verify(player.stop()).called(1);
  });
}
