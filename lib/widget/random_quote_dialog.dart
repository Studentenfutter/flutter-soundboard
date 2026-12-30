import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:pocket_scat/util/quote.dart';

/// Plays a random quote without saying which one it is, until the user asks for the answer.
class RandomQuoteDialog extends StatefulWidget {
  final List<Quote> quotes;
  final Random? random;

  const RandomQuoteDialog(this.quotes, {super.key, this.random}) : assert(quotes.length > 0);

  @override
  State<RandomQuoteDialog> createState() => _RandomQuoteDialogState();
}

class _RandomQuoteDialogState extends State<RandomQuoteDialog> {
  static const double _imageSize = 200;

  late final Random _random = widget.random ?? Random();
  late Quote _quote;

  /// The sound that is played: the quote itself, or one of its variants
  late Quote _sound;
  bool _revealed = false;

  @override
  void initState() {
    super.initState();
    _quote = _pick(widget.quotes);
    _sound = _pick(_quote.playable);
    unawaited(_sound.play());
  }

  @override
  void dispose() {
    unawaited(stopPlayback());
    super.dispose();
  }

  Quote _pick(List<Quote> candidates) => candidates[_random.nextInt(candidates.length)];

  void _next() {
    // Don't play the same animal twice in a row, unless it's the only one
    final others = widget.quotes.where((q) => q != _quote).toList();
    setState(() {
      _quote = _pick(others.isEmpty ? widget.quotes : others);
      _sound = _pick(_quote.playable);
      _revealed = false;
    });
    unawaited(_sound.play());
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    scrollable: true,
    title: Text(_revealed ? 'Auflösung' : 'Welches Tier ist das?', textAlign: TextAlign.center),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox.square(dimension: _imageSize, child: _revealed ? _buildAnswerImage() : _buildPlaceholder()),
        ),
        const SizedBox(height: 16),
        Text(_revealed ? _quote.name : '???', textAlign: TextAlign.center, style: const TextStyle(fontSize: 20)),
        if (_revealed && _sound != _quote) Text(_sound.name, textAlign: TextAlign.center),
        const SizedBox(height: 16),
        _revealed
            ? FilledButton.icon(onPressed: _next, icon: const Icon(Icons.shuffle), label: const Text('Nächstes Tier'))
            : FilledButton.icon(
                onPressed: () => setState(() => _revealed = true),
                icon: const Icon(Icons.visibility),
                label: const Text('Auflösen'),
              ),
      ],
    ),
    actions: [
      TextButton(onPressed: _sound.play, child: const Text('Nochmal anhören')),
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Schließen')),
    ],
  );

  Widget _buildAnswerImage() => Image(image: _quote.getImage(), fit: BoxFit.cover, excludeFromSemantics: true);

  Widget _buildPlaceholder() => ColoredBox(
    color: Colors.green.shade50,
    child: Icon(Icons.question_mark, size: 96, color: Colors.green.shade700),
  );
}
