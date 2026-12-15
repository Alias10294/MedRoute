import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

class CompressionPayload {
  final Uint8List rawBytes;
  final int maxWidth;
  final int quality;

  const CompressionPayload({
    required this.rawBytes,
    this.maxWidth = 1280,
    this.quality = 75,
  });
}

/// Fonction top-level exécutée dans un Isolate séparé
Uint8List _compressImageIsolate(CompressionPayload payload) {
  final decoded = img.decodeImage(payload.rawBytes);
  if (decoded == null) return payload.rawBytes;

  final resized = decoded.width > payload.maxWidth
      ? img.copyResize(decoded, width: payload.maxWidth)
      : decoded;

  return Uint8List.fromList(
    img.encodeJpg(resized, quality: payload.quality),
  );
}

class ImageCompressor {
  static Future<File> compressFile(File sourceFile, String targetPath) async {
    final bytes = await sourceFile.readAsBytes();
    final compressedBytes = await compute(
      _compressImageIsolate,
      CompressionPayload(rawBytes: bytes),
    );
    final outFile = File(targetPath);
    return await outFile.writeAsBytes(compressedBytes, flush: true);
  }
}