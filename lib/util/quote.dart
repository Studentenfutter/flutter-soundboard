import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/widgets.dart';
import 'package:pocket_scat/util/globals.dart';

import 'quote_source.dart';

class Quote {
  final String filename;
  final String name;
  final QuoteSource source;
  final String searchStr;
  final String? imageName;

  /// Explains the sound. Shown in the menu of the quote this is a variant of.
  final String? description;

  /// Different sounds to choose from, instead of a single one. This quote then has no audio file itself.
  final List<Quote> variants;

  const Quote(this.filename, this.name, this.source, this.searchStr, [this.imageName])
    : description = null,
      variants = const [];

  const Quote.variant(this.filename, this.name, this.source, this.imageName, this.description)
    : searchStr = '',
      variants = const [];

  const Quote.withVariants(this.name, this.source, this.searchStr, this.imageName, this.variants)
    : filename = '',
      description = null;

  /// All quotes that can be played: the variants if there are any, otherwise just this one.
  List<Quote> get playable => variants.isEmpty ? [this] : variants;

  bool containsSearchTerm(String searchTerm) {
    if (searchTerm.isEmpty) return true;

    final lowerCased = searchTerm.toLowerCase();

    return name.toLowerCase().contains(lowerCased) ||
        searchStr.toLowerCase().contains(lowerCased) ||
        source.containsSearchTerm(lowerCased) ||
        variants.any((v) => v.name.toLowerCase().contains(lowerCased));
  }

  AssetImage getImage() => AssetImage('assets/images/${imageName ?? source.imageName}.png');

  Future<void> shareAudio(BuildContext context) async {
    quoteBeingShared = this;
    try {
      await fileSharer.shareFile(name, '$filename.mp3', context, 'audio/mpeg');
    } finally {
      quoteBeingShared = null;
    }
  }

  Future<void> play() async {
    await audioPlayer.stop();
    await audioPlayer.play(AssetSource('$filename.mp3'));
  }
}

Future<void> stopPlayback() => audioPlayer.stop();

PlayerState getPlaybackState() => audioPlayer.state;
