import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pocket_scat/util/geo.dart';
import 'package:pocket_scat/util/quote.dart';

import 'variants_sheet.dart';

class QuoteButton extends StatelessWidget {
  final Quote _quote;

  /// In meters. Null if unknown.
  final double? distance;

  const QuoteButton(this._quote, {super.key, this.distance});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onLongPress: () {
      _quote.variants.isEmpty ? _quote.shareAudio(context) : showVariants(context, _quote);
    },
    child: CupertinoButton(
      child: Stack(
        children: <Widget>[
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              image: DecorationImage(image: _quote.getImage()),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          if (distance case final distance?) _buildDistance(distance),
          if (_quote.variants.isNotEmpty) _buildVariantsBadge(),
          _buildTextOverlay(context),
        ],
      ),
      onPressed: () => _quote.variants.isEmpty ? _quote.play() : showVariants(context, _quote),
    ),
  );

  Widget _buildTextOverlay(BuildContext context) => Positioned(
    bottom: 0,
    left: 0,
    right: 0,
    child: Container(
      decoration: const BoxDecoration(
        color: Color.fromRGBO(0, 0, 0, 0.75),
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(12), bottomLeft: Radius.circular(12)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(5, 10, 5, 10),
        child: Text(
          _quote.name,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
    ),
  );

  Widget _buildVariantsBadge() => Positioned(
    top: 8,
    right: 8,
    child: Container(
      padding: const EdgeInsets.all(6),
      decoration: const BoxDecoration(color: Color.fromRGBO(0, 0, 0, 0.75), shape: BoxShape.circle),
      child: const Icon(Icons.queue_music, color: Colors.white, size: 20, semanticLabel: 'Mehrere Lautarten'),
    ),
  );

  Widget _buildDistance(double meters) => Positioned(
    top: 8,
    left: 8,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: const BoxDecoration(
        color: Color.fromRGBO(0, 0, 0, 0.75),
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: Text(
        formatMeters(meters),
        semanticsLabel: '${formatMeters(meters)} entfernt',
        style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
