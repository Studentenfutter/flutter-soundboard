import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_scat/util/quotes_list.dart';

const LISTS = {'Alles': ALL_QUOTES, 'Affen': AFFEN, 'Clemenshof': CLEMENSHOF, 'Katzen': KATZEN, 'Quiz': QUIZ};

// Bundled, but not (or no longer) shown on any tab
const KNOWN_UNUSED = {
  'assets/1_Poitou_Esel.mp3',
  'assets/Poitou_Esel_Hengst.mp3',
  'assets/images/King_Julien.png',
  'assets/images/logo.png',
  'assets/images/logo_klein.png',
  'assets/images/poitou_esel.png',
};

void main() {
  LISTS.forEach((name, quotes) {
    group(name, () {
      test('audio file and image should exist for all quotes', () {
        for (final quote in quotes) {
          for (final path in ['assets/${quote.filename}.mp3', quote.getImage().assetName]) {
            expect(_exists(path), isTrue, reason: '$path does not exist');
          }
        }
      });

      test('should not contain the same sound twice', () {
        expect(quotes.map((q) => q.filename).toSet().length, quotes.length);
      });
    });
  });

  test('all assets should be used by at least one quote', () {
    final used = {
      for (final quote in LISTS.values.expand((q) => q)) ...[
        'assets/${quote.filename}.mp3',
        quote.getImage().assetName,
      ],
    };
    final assets = Directory('assets').listSync(recursive: true).whereType<File>().map((f) => f.path).toSet();

    expect(assets.difference(used), KNOWN_UNUSED);
  });
}

// Compares names from a directory listing, so that wrong casing is also caught on case-insensitive file systems
bool _exists(String path) => File(path).parent.listSync().any((f) => f.path == path);
