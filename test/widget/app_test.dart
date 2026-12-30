import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:pocket_scat/util/globals.dart';
import 'package:pocket_scat/util/location_source.dart';
import 'package:pocket_scat/util/location_tracker.dart';
import 'package:pocket_scat/util/quotes_list.dart';
import 'package:pocket_scat/widget/app.dart';
import 'package:pocket_scat/widget/quote_button.dart';
import 'package:pocket_scat/widget/random_quote_dialog.dart';

import '../util/fake_location_source.dart';
import '../util/quote_test.mocks.dart';

final quoteA = ALL_QUOTES[0];
final quoteB = ALL_QUOTES[1];

const app = App(allQuotes: ALL_QUOTES, affen: AFFEN, clemenshof: CLEMENSHOF, katzen: KATZEN, quiz: QUIZ);

void main() {
  late MockAudioPlayer player;

  setUp(() {
    player = MockAudioPlayer();
    audioPlayer = player;
    locationTracker = LocationTracker(FakeLocationSource(LocationAccess.denied));
  });

  Finder button(String name) => find.widgetWithText(QuoteButton, name);

  testWidgets('Should show the animals on the very first frame, without a splash screen', (tester) async {
    await tester.pumpWidget(app);

    expect(button(quoteA.name), findsOneWidget);
    expect(find.text(APP_NAME), findsOneWidget);
  });

  testWidgets('Each tab should show its own list', (tester) async {
    // Large enough for every list to be built completely
    tester.view.physicalSize = const Size(1600, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app);

    const tabs = {'Alles': ALL_QUOTES, 'Affen': AFFEN, 'Clemenshof': CLEMENSHOF, 'Katzen': KATZEN, 'Quiz': QUIZ};
    for (final MapEntry(key: tab, value: quotes) in tabs.entries) {
      await tester.tap(find.widgetWithText(Tab, tab));
      await tester.pumpAndSettle();

      final shown = tester
          .widgetList<Text>(find.descendant(of: find.byType(QuoteButton), matching: find.byType(Text)))
          .map((t) => t.data);
      expect(shown, quotes.map((q) => q.name), reason: tab);
    }
  });

  testWidgets('Should search quotes, and clear the search when cancelled', (tester) async {
    await tester.pumpWidget(app);

    await tester.tap(find.byIcon(Icons.search));
    await tester.pump();
    await tester.enterText(find.byType(TextField), quoteB.name.substring(2));
    await tester.pump();

    expect(button(quoteA.name), findsNothing);
    expect(button(quoteB.name), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    expect(button(quoteA.name), findsOneWidget);
    expect(button(quoteB.name), findsOneWidget);
  });

  testWidgets('Should be able to search using keyboard only', (tester) async {
    await tester.pumpWidget(app);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    expect(Focus.of(tester.element(find.byIcon(Icons.search))).hasFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(find.byIcon(Icons.close), findsOneWidget);
    expect(tester.testTextInput.isVisible, isTrue);

    tester.testTextInput.enterText(quoteB.name.substring(2));
    await tester.pump();
    expect(button(quoteA.name), findsNothing);
    expect(button(quoteB.name), findsOneWidget);
  });

  testWidgets('Random button should only pick from the search results', (tester) async {
    await tester.pumpWidget(app);
    await tester.tap(find.byIcon(Icons.search));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'Uhu');
    await tester.pump();

    await tester.tap(find.byTooltip('Zufällige Tierstimme'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Auflösen'));
    await tester.pump();

    expect(find.descendant(of: find.byType(RandomQuoteDialog), matching: find.text('Uhu')), findsOneWidget);
  });

  testWidgets('Random button should be disabled without search results', (tester) async {
    await tester.pumpWidget(app);
    await tester.tap(find.byIcon(Icons.search));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'gibt es nicht');
    await tester.pump();

    await tester.tap(find.byTooltip('Zufällige Tierstimme'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(RandomQuoteDialog), findsNothing);
    verifyNever(player.play(any));
  });

  testWidgets('Pause button should stop the sound', (tester) async {
    await tester.pumpWidget(app);
    await tester.tap(find.byTooltip('Sound anhalten'));
    verify(player.stop());
  });

  testWidgets('Should lay out without overflow on a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app);

    await tester.tap(find.byTooltip('Info'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Schließen'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Zufällige Tierstimme'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Auflösen'));
    await tester.tap(find.text('Auflösen'));
    await tester.pumpAndSettle();

    expect(find.text('Auflösung'), findsOneWidget);
  });
}
