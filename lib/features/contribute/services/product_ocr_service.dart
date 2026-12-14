// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'dart:typed_data';
import '../../../services/analyzer/allergen_canonicalizer.dart';
import '../widgets/contribute_allergen_sheet.dart';
import 'ocr_runner_stub.dart'
    if (dart.library.io) 'ocr_runner_mobile.dart';

class OcrPrefillResult {
  final String ingredientsText;
  final List<AllergenSelectionOption> detectedAllergens;

  const OcrPrefillResult({
    required this.ingredientsText,
    required this.detectedAllergens,
  });

  bool get hasAnyData =>
      ingredientsText.isNotEmpty || detectedAllergens.isNotEmpty;
}

class ProductOcrService {
  static final RegExp _ingredientsHeaderRegex = RegExp(
    r'\b(ingredient[i1l]|ingredients|ingr[eé]dients|zutaten|ingredientes)\s*[:\-]\s*',
    caseSensitive: false,
  );

  static final RegExp _trailingNoiseRegex = RegExp(
    r'\b(pu[oò]\s+contenere|may\s+contain|tracce\s+di|traces\s+of|peut\s+contenir|kann\s+spuren|puede\s+contener|conserva\w*\s+(il|la|in|al)|una\s+volta\s+apert[oa]|tieni\s+il|agitare|agita\s+prima|da\s+consumarsi|preferibilmente\s+entro|modalit[aà]\s+d.?uso|valori\s+nutrizion\w*|tabella\s+nutrizion\w*|dichiarazione\s+nutrizion\w*|informazioni\s+nutrizion\w*|nutrition\s+facts|nutritional\s+information|prodotto\s+(da|e\s+confezionato)|confezionato\s+da|peso\s+netto)\b',
    caseSensitive: false,
  );

  static final RegExp _tracesClauseRegex = RegExp(
    r'(pu[oò]\s+contenere(?:\s+tracce\s+di)?|may\s+contain(?:\s+traces\s+of)?|tracce\s+di|traces\s+of|peut\s+contenir(?:\s+des\s+traces\s+de)?|kann\s+spuren\s+von|puede\s+contener(?:\s+trazas\s+de)?)\s*[:\-]?\s*([^.\n]+)',
    caseSensitive: false,
  );

  static Future<OcrPrefillResult?> extractFromImagePath(
    String imagePath, {
    required String preferredLanguage,
  }) async {
    final rawText = await runPlatformOcr(imagePath);
    if (rawText == null || rawText.trim().isEmpty) return null;

    final parsed = parseOcrText(rawText, preferredLanguage: preferredLanguage);
    return parsed.hasAnyData ? parsed : null;
  }

  static Future<OcrPrefillResult?> extractFromImageBytes(
    Uint8List imageBytes, {
    required String preferredLanguage,
  }) async {
    final rawText = await runPlatformOcrBytes(imageBytes);
    if (rawText == null || rawText.trim().isEmpty) return null;

    final parsed = parseOcrText(rawText, preferredLanguage: preferredLanguage);
    return parsed.hasAnyData ? parsed : null;
  }

  static OcrPrefillResult parseOcrText(
    String rawText, {
    required String preferredLanguage,
  }) {
    final normalized = rawText
        .replaceAll('\r\n', '\n')
        .replaceAll(RegExp(r'\s*\n\s*'), ' ')
        .replaceAll(RegExp(r'\s{2,}'), ' ')
        .trim();

    String ingredients = '';
    final headerMatch = _ingredientsHeaderRegex.firstMatch(normalized);
    if (headerMatch != null) {
      ingredients = normalized.substring(headerMatch.end).trim();
    }

    if (ingredients.isNotEmpty) {
      final noiseMatch = _trailingNoiseRegex.firstMatch(ingredients);
      if (noiseMatch != null && noiseMatch.start > 5) {
        ingredients = ingredients.substring(0, noiseMatch.start).trim();
      }
      if (ingredients.endsWith(':') ||
          ingredients.endsWith('-') ||
          ingredients.endsWith(',')) {
        ingredients = ingredients.substring(0, ingredients.length - 1).trim();
      }
    }

    final List<AllergenSelectionOption> detectedAllergens = [];
    final Set<String> seenCanonical = {};

    for (final match in _tracesClauseRegex.allMatches(normalized)) {
      final clause = (match.group(2) ?? '').toLowerCase();
      if (clause.isEmpty) continue;

      for (final entry in AllergenCanonicalizer.allergenCanonical.entries) {
        final keyword = entry.key.toLowerCase();
        if (keyword.length < 3 || keyword.contains('-and-')) continue;

        final wordRegex = RegExp(
          '(^|[^a-zA-ZÀ-ÿ])${RegExp.escape(keyword)}([^a-zA-ZÀ-ÿ]|\$)',
        );
        if (wordRegex.hasMatch(clause) && seenCanonical.add(entry.value)) {
          final option = AllergenSelectionOption.fromCanonical(
            entry.value,
            preferredLanguage,
          );
          if (option != null) {
            detectedAllergens.add(option);
          }
        }
      }
    }

    return OcrPrefillResult(
      ingredientsText: ingredients,
      detectedAllergens: detectedAllergens,
    );
  }
}
