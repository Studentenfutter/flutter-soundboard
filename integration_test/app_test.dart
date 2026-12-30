import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pocket_scat/util/globals.dart';
import 'package:pocket_scat/util/location_source.dart';
import 'package:pocket_scat/util/location_tracker.dart';
import 'package:pocket_scat/util/quote.dart';
import 'package:pocket_scat/util/quotes_list.dart';
import 'package:pocket_scat/widget/app.dart';
import 'package:pocket_scat/widget/quote_button.dart';

import '../test/util/fake_location_source.dart';

// Quotes that are played and shared directly, without a menu
final quoteOne = ALL_QUOTES.where((q) => q.variants.isEmpty).first;
final quoteTwo = ALL_QUOTES.where((q) => q.variants.isEmpty).elementAt(1);
final testQuotes = [quoteOne, quoteTwo];

App _app(List<Quote> quotes) => App(allQuotes: quotes, affen: quotes, clemenshof: quotes, katzen: quotes, quiz: quotes);

/// Loading the first sound can take a while on a slow device
Future<void> _waitForState(WidgetTester tester, App app, PlayerState state) async {
  for (var i = 0; i < 100 && app.getAudioPlayerState() != state; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // The permission dialog would cover the app, and the distances would change the order
  setUp(() => locationTracker = LocationTracker(FakeLocationSource(LocationAccess.denied)));

  testWidgets('can filter by search and cancel search', (WidgetTester tester) async {
    await tester.pumpWidget(_app(testQuotes));

    expect(find.widgetWithText(QuoteButton, quoteOne.name), findsOneWidget);
    expect(find.widgetWithText(QuoteButton, quoteTwo.name), findsOneWidget);

    // Tap the search icon and enter text
    await tester.tap(find.byIcon(Icons.search));
    await tester.pump();

    await tester.enterText(find.byType(TextField), quoteTwo.name);
    await tester.pump();

    // Verify that our search has been applied
    expect(find.widgetWithText(QuoteButton, quoteOne.name), findsNothing);
    expect(find.widgetWithText(QuoteButton, quoteTwo.name), findsOneWidget);

    // Close the search
    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    // Search should be cancelled
    expect(find.widgetWithText(QuoteButton, quoteOne.name), findsOneWidget);
    expect(find.widgetWithText(QuoteButton, quoteTwo.name), findsOneWidget);
  });

  testWidgets('can play back quotes', (WidgetTester tester) async {
    final app = _app(ALL_QUOTES);
    await tester.pumpWidget(app);
    expect(app.getAudioPlayerState(), PlayerState.stopped);

    await tester.tap(find.text(quoteOne.name));
    await _waitForState(tester, app, PlayerState.playing);

    expect(app.getAudioPlayerState(), PlayerState.playing);

    await tester.tap(find.byTooltip('Sound anhalten'));
    await _waitForState(tester, app, PlayerState.stopped);

    expect(app.getAudioPlayerState(), PlayerState.stopped);
  });

  testWidgets('can share quotes', (WidgetTester tester) async {
    final app = _app(testQuotes);
    await tester.pumpWidget(app);

    expect(app.getQuoteCurrentlyBeingShared(), null);

    await tester.longPress(find.text(quoteOne.name));
    await tester.pumpAndSettle(const Duration(milliseconds: 1000));

    expect(app.getQuoteCurrentlyBeingShared(), quoteOne);
  });
}
