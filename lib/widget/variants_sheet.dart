import 'package:material_ui/material_ui.dart';
import 'package:pocket_scat/util/quote.dart';

/// Lets the user choose which of the quote's variants to play or share.
Future<void> showVariants(BuildContext context, Quote quote) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (context) => SingleChildScrollView(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('${quote.name} – Lautarten', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        for (final variant in quote.variants)
          ListTile(
            leading: Icon(Icons.play_circle, size: 40, color: Theme.of(context).colorScheme.primary),
            title: Text(variant.name),
            subtitle: Text(variant.description ?? ''),
            onTap: variant.play,
            trailing: IconButton(
              tooltip: '${variant.name} teilen',
              icon: const Icon(Icons.share),
              onPressed: () => variant.shareAudio(context),
            ),
          ),
        const TextButton(onPressed: stopPlayback, child: Text('Sound anhalten')),
      ],
    ),
  ),
);
