import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pocket_scat/util/globals.dart';
import 'package:pocket_scat/util/location_source.dart';
import 'package:pocket_scat/util/location_tracker.dart';
import 'package:pocket_scat/util/quotes_list.dart';
import 'package:pocket_scat/widget/app.dart';
import 'package:pocket_scat/widget/quote_button.dart';

import '../util/fake_location_source.dart';

const app = App(allQuotes: ALL_QUOTES, affen: AFFEN, clemenshof: CLEMENSHOF, katzen: KATZEN, quiz: QUIZ);

void main() {
  late FakeLocationSource source;

  Future<void> start(WidgetTester tester, LocationAccess access) async {
    source = FakeLocationSource(access);
    locationTracker = LocationTracker(source);
    await tester.pumpWidget(app);
    await tester.pump();
  }

  List<String?> textsOfFirstTile(WidgetTester tester) => tester
      .widgetList<Text>(find.descendant(of: find.byType(QuoteButton).first, matching: find.byType(Text)))
      .map((t) => t.data)
      .toList();

  testWidgets('should show the closest animal first, and follow the user', (tester) async {
    await start(tester, LocationAccess.granted);
    expect(find.text('Dein Standort wird gesucht …'), findsOneWidget);

    // In the meerkat enclosure
    source.moveTo(50.95861, 6.97481);
    await tester.pump();
    await tester.pump();
    expect(textsOfFirstTile(tester), unorderedEquals(['0 m', 'Erdmännchen']));
    expect(find.byIcon(Icons.location_on), findsNothing);

    // In the tiger enclosure
    source.moveTo(50.96149, 6.97828);
    await tester.pump();
    await tester.pump();
    expect(textsOfFirstTile(tester), unorderedEquals(['0 m', 'Sibirischer Tiger']));
  });

  testWidgets('should only use the location while the first tab is visible', (tester) async {
    await start(tester, LocationAccess.granted);
    source.moveTo(50.96149, 6.97828);
    await tester.pump();
    await tester.pump();
    expect(source.isUsed, isTrue);

    await tester.tap(find.widgetWithText(Tab, 'Katzen'));
    await tester.pumpAndSettle();
    expect(source.isUsed, isFalse);
    expect(find.text('0 m'), findsNothing);
    expect(textsOfFirstTile(tester), [KATZEN.first.name]);

    await tester.tap(find.widgetWithText(Tab, 'Alles'));
    await tester.pumpAndSettle();
    expect(source.isUsed, isTrue);
    expect(textsOfFirstTile(tester), contains('Sibirischer Tiger'));

    for (final state in [AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.paused]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
    expect(source.isUsed, isFalse);

    for (final state in [AppLifecycleState.hidden, AppLifecycleState.inactive, AppLifecycleState.resumed]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
    await tester.pump();
    expect(source.isUsed, isTrue);
  });

  testWidgets('should work without permission, and only ask again if the user wants to', (tester) async {
    await start(tester, LocationAccess.denied);
    expect(textsOfFirstTile(tester), [ALL_QUOTES.first.name]);

    await tester.tap(find.widgetWithText(Tab, 'Katzen'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(Tab, 'Alles'));
    await tester.pumpAndSettle();
    expect(source.asked, [true, false]);

    source.result = LocationAccess.granted;
    await tester.tap(find.text('Erlauben'));
    await tester.pump();
    await tester.pump();
    expect(source.asked.last, isTrue);
    expect(source.isUsed, isTrue);
  });

  testWidgets('should open the settings if permission can only be given there', (tester) async {
    await start(tester, LocationAccess.deniedForever);
    await tester.tap(find.text('Einstellungen'));
    expect(source.openedSettings, [LocationAccess.deniedForever]);
  });

  testWidgets('should notice when the location is switched off', (tester) async {
    await start(tester, LocationAccess.granted);
    source.moveTo(50.96149, 6.97828);
    await tester.pump();
    source.controller.addError(const LocationLost(LocationAccess.switchedOff));
    await tester.pumpAndSettle();

    expect(textsOfFirstTile(tester), [ALL_QUOTES.first.name]);
    await tester.tap(find.text('Einschalten'));
    expect(source.openedSettings, [LocationAccess.switchedOff]);
  });

  testWidgets('should tell if the location is inaccurate', (tester) async {
    await start(tester, LocationAccess.granted);
    source.moveTo(50.96149, 6.97828, accuracy: 2000);
    await tester.pump();
    await tester.pump();
    expect(find.text('Dein Standort ist gerade nur auf 2.000 m genau.'), findsOneWidget);
  });

  testWidgets('should continue after a temporary failure', (tester) async {
    await start(tester, LocationAccess.granted);
    source.moveTo(50.96149, 6.97828);
    source.controller.addError(Exception('no reception'));
    await tester.pump();
    await tester.pump();
    expect(textsOfFirstTile(tester), contains('Sibirischer Tiger'));

    source.moveTo(50.95861, 6.97481);
    await tester.pump();
    await tester.pump();
    expect(textsOfFirstTile(tester), contains('Erdmännchen'));
  });

  testWidgets('should not offer settings where there are none', (tester) async {
    source = FakeLocationSource(LocationAccess.deniedForever)..hasSettings = false;
    locationTracker = LocationTracker(source);
    await tester.pumpWidget(app);
    await tester.pump();

    expect(find.text('Auf dieser Seite ist der Standort nicht freigegeben.'), findsOneWidget);
    expect(find.byType(TextButton), findsNothing);
  });
}
