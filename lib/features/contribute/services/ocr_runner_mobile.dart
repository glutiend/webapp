// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'dart:io' show Directory, File, Platform;
import 'dart:typed_data';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

Future<String?> runPlatformOcr(String imagePath) async {
  if (!Platform.isAndroid && !Platform.isIOS) return null;
  if (imagePath.isEmpty) return null;

  final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
  try {
    final inputImage = InputImage.fromFilePath(imagePath);
    final recognizedText = await recognizer.processImage(inputImage);
    final text = recognizedText.text.trim();
    return text.isEmpty ? null : text;
  } catch (_) {
    return null;
  } finally {
    await recognizer.close();
  }
}

Future<String?> runPlatformOcrBytes(Uint8List imageBytes) async {
  if (!Platform.isAndroid && !Platform.isIOS) return null;
  if (imageBytes.isEmpty) return null;

  final tempFile = File(
    '${Directory.systemTemp.path}/glutiend_ocr_${DateTime.now().microsecondsSinceEpoch}.jpg',
  );
  try {
    await tempFile.writeAsBytes(imageBytes, flush: true);
    return await runPlatformOcr(tempFile.path);
  } catch (_) {
    return null;
  } finally {
    try {
      if (await tempFile.exists()) {
        await tempFile.delete();
      }
    } catch (_) {}
  }
}
