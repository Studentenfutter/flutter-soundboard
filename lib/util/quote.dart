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

  const Quote(this.filename, this.name, this.source, this.searchStr, [this.imageName]);

  bool containsSearchTerm(String searchTerm) {
    if (searchTerm.isEmpty) return true;

    final lowerCased = searchTerm.toLowerCase();

    return name.toLowerCase().contains(lowerCased) ||
        searchStr.toLowerCase().contains(lowerCased) ||
        source.containsSearchTerm(lowerCased);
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
