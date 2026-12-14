// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'dart:io' show Platform;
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
