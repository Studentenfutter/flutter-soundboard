import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class FileSharer {
  Future<ShareResult> shareFile(String name, String filename, BuildContext context, String mimeType) async {
    final bundle = DefaultAssetBundle.of(context);
    final bytes = await bundle.load('assets/$filename');
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/$filename');
    await file.writeAsBytes(bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes));

    return SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: mimeType, name: filename)],
        subject: name,
      ),
    );
  }
}
