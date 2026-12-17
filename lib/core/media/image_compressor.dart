import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import '../error/app_failure.dart';
import '../error/result.dart';

class _CompressionPayload {
  final Uint8List rawBytes;
  const _CompressionPayload(this.rawBytes);
}

/// Fonction top-level exécutée dans un Isolate séparé via compute() (Section 5.5)
Uint8List _compressInIsolate(_CompressionPayload payload) {
  final decoded = img.decodeImage(payload.rawBytes);
  if (decoded == null) {
    throw const FormatException('Image corrompue ou format non supporté');
  }
  final resized = decoded.width > 1280 ? img.copyResize(decoded, width: 1280) : decoded;
  return Uint8List.fromList(img.encodeJpg(resized, quality: 78));
}

class ImageCompressorService {
  Future<Result<File, CameraFailure>> compressPhoto(File sourceFile) async {
    try {
      final rawBytes = await sourceFile.readAsBytes();
      final targetPath =
          '${sourceFile.parent.path}/medroute_proof_${DateTime.now().millisecondsSinceEpoch}.jpg';

      final compressedBytes = await compute(
        _compressInIsolate,
        _CompressionPayload(rawBytes),
      );

      final outputFile = await File(targetPath).writeAsBytes(compressedBytes, flush: true);
      return Success(outputFile);
    } catch (_) {
      return const Failure(CameraFailure('Échec de la compression de la preuve photographique.'));
    }
  }
}
