import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:pocket_scat/util/globals.dart';
import 'package:pocket_scat/util/quote.dart';
import 'package:pocket_scat/util/quotes_list.dart';
import 'package:pocket_scat/widget/quote_button.dart';

import '../util/quote_test.mocks.dart';

void main() {
  late MockAudioPlayer player;
  late MockFileSharer sharer;

  setUp(() {
    player = MockAudioPlayer();
    audioPlayer = player;
    sharer = MockFileSharer();
    fileSharer = sharer;
  });

  Future<void> show(WidgetTester tester, Quote quote) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: Center(child: QuoteButton(quote))),
      ),
    );
  }

  String playedFile() => (verify(player.play(captureAny)).captured.single as AssetSource).path;

  testWidgets('should play a quote without variants directly', (tester) async {
    final quote = ALL_QUOTES.singleWhere((q) => q.name == 'Erdmännchen');
    await show(tester, quote);
    expect(find.byIcon(Icons.queue_music), findsNothing);

    await tester.tap(find.byType(QuoteButton));
    await tester.pumpAndSettle();

    expect(playedFile(), 'Erdmaennchen.mp3');
    expect(find.byType(BottomSheet), findsNothing);
  });

  testWidgets('should offer a menu to choose and share the variants', (tester) async {
    await show(tester, ORANG_UTAN);
    expect(find.byIcon(Icons.queue_music), findsOneWidget);

    await tester.tap(find.byType(QuoteButton));
    await tester.pumpAndSettle();
    verifyNever(player.play(any));

    for (final variant in ORANG_UTAN.variants) {
      await tester.ensureVisible(find.text(variant.name));
      await tester.pumpAndSettle();
      await tester.tap(find.text(variant.name));
      await tester.pumpAndSettle();
      expect(playedFile(), '${variant.filename}.mp3');

      await tester.tap(find.byTooltip('${variant.name} teilen'));
      await tester.pumpAndSettle();
      verify(sharer.shareFile(variant.name, '${variant.filename}.mp3', any, 'audio/mpeg'));
    }
  });

  testWidgets('long press should open the menu too, as there is no single file to share', (tester) async {
    await show(tester, ORANG_UTAN);
    await tester.longPress(find.byType(QuoteButton));
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsOneWidget);
    verifyZeroInteractions(sharer);
  });
}
