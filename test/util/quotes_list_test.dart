import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_scat/util/enclosures.dart';
import 'package:pocket_scat/util/quotes_list.dart';

const LISTS = {'Alles': ALL_QUOTES, 'Affen': AFFEN, 'Clemenshof': CLEMENSHOF, 'Katzen': KATZEN, 'Quiz': QUIZ};

// Bundled, but not (or no longer) shown on any tab
const KNOWN_UNUSED = {'assets/images/logo.png', 'assets/images/logo_klein.png', 'assets/images/poitou_esel.png'};

void main() {
  LISTS.forEach((name, quotes) {
    group(name, () {
      test('audio file and image should exist for all quotes', () {
        for (final quote in quotes.expand((q) => q.playable)) {
          for (final path in ['assets/${quote.filename}.mp3', quote.getImage().assetName]) {
            expect(_exists(path), isTrue, reason: '$path does not exist');
          }
        }
      });

      test('should not contain the same sound twice', () {
        expect(
          quotes.expand((q) => q.playable).map((q) => q.filename).toSet().length,
          quotes.expand((q) => q.playable).length,
        );
      });
    });
  });

  test('all animals should be mapped to their enclosures', () {
    expect(ENCLOSURES.keys.toSet(), LISTS.values.expand((q) => q).map((q) => q.name).toSet());
  });

  test('all assets should be used by at least one quote', () {
    final used = {
      for (final quote in LISTS.values.expand((q) => q).expand((q) => q.playable)) ...[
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
