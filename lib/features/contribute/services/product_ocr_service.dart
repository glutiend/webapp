// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'dart:typed_data';
import '../../../models/models.dart';
import '../../../services/analyzer/analyzer.dart';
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
    r'\b(ingredient[i1l]|ingredients|ingr[eé]dients|zutaten|ingredientes)\s*[:\-]?\s*',
    caseSensitive: false,
  );

  static final RegExp _trailingNoiseRegex = RegExp(
    r'\b(conserva\w*\s+(il|la|in|al)|una\s+volta\s+apert[oa]|tieni\s+il|agitare|agita\s+prima|da\s+consumarsi|preferibilmente\s+entro|modalit[aà]\s+d.?uso|valori\s+nutrizion\w*|tabella\s+nutrizion\w*|dichiarazione\s+nutrizion\w*|informazioni\s+nutrizion\w*|nutrition\s+facts|nutritional\s+information|prodotto\s+(da|e\s+confezionato)|confezionato\s+da|peso\s+netto)\b',
    caseSensitive: false,
  );

  static final RegExp _tracesClauseRegex = RegExp(
    r'(pu[oò]\s+contenere(?:\s+tracce\s+di)?|may\s+contain(?:\s+traces\s+of)?|tracce\s+di|traces\s+of|peut\s+contenir(?:\s+des\s+traces\s+de)?|kann\s+spuren\s+von|puede\s+contener(?:\s+trazas\s+de)?)\s*[:\-]?\s*([^.\n]+)',
    caseSensitive: false,
  );

  static final RegExp _negatedAllergenRegex = RegExp(
    r'\b(?:senza|privo\s+di|priva\s+di|free\s+from|without|no|sans|sin|libre\s+de|ohne|frei\s+von)\s+[\p{L}\-]+|\b[\p{L}\-]+[\-\s]free\b',
    caseSensitive: false,
    unicode: true,
  );

  static const Set<String> _glutenKeys = {
    'gluten',
    'wheat',
    'barley',
    'rye',
    'oat',
    'spelt',
  };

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
    final normalized = GlutenRules.normalizeOcrText(rawText);

    String ingredients = '';
    final headerMatch = _ingredientsHeaderRegex.firstMatch(normalized);
    if (headerMatch != null) {
      ingredients = normalized.substring(headerMatch.end).trim();
    } else if (normalized.isNotEmpty) {
      // Se l'utente ha ritagliato direttamente il riquadro ingredienti tagliando
      // via l'intestazione "Ingredienti:", usiamo comunque il testo ripulito.
      ingredients = normalized;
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

    void addCanonical(String canonical) {
      if (!seenCanonical.add(canonical)) return;
      final option = AllergenSelectionOption.fromCanonical(
        canonical,
        preferredLanguage,
      );
      if (option != null) {
        detectedAllergens.add(option);
      }
    }

    // Combina ingredienti + eventuali clausole "Può contenere..." / "Tracce di..."
    final String tracesText = _tracesClauseRegex
        .allMatches(normalized)
        .map((m) => m.group(0) ?? '')
        .join(' ');
    final String analysisSource = '$ingredients $tracesText'.trim();

    if (analysisSource.isNotEmpty) {
      // 1. Motore Glutine esistente (multilingua + gestione "senza glutine", grano saraceno, ecc.)
      final glutenAnalysis = AnalyzerService.analyzeGlutenSafety(
        name: '',
        brand: '',
        ingredients: analysisSource,
        allergensList: const [],
        reportCount: 0,
        categoriesTags: const [],
        strictMode: true,
        warnAdditives: false,
        alertLactose: false,
        preferredLanguage: preferredLanguage,
      );

      for (final alg in glutenAnalysis.allergens) {
        final canonical =
            AllergenCanonicalizer.allergenCanonical[alg.toLowerCase()];
        if (canonical != null) {
          addCanonical(canonical);
        }
      }

      if (glutenAnalysis.status == GlutenSafetyStatus.nonAdatto ||
          glutenAnalysis.ingredientsAnalyzed.any(
            (i) => i.dangerLevel == 'danger',
          )) {
        final sanitizedForGluten = GlutenRules.sanitizeForGluten(
          analysisSource.toLowerCase(),
        );
        bool addedSpecificCereal = false;
        for (final entry in AllergenCanonicalizer.allergenCanonical.entries) {
          if (!_glutenKeys.contains(entry.value) ||
              entry.value == 'gluten' ||
              entry.key.contains('-and-')) {
            continue;
          }
          if (GlutenRules.containsKeyword(sanitizedForGluten, entry.key)) {
            addCanonical(entry.value);
            addedSpecificCereal = true;
          }
        }
        if (!addedSpecificCereal) {
          addCanonical('gluten');
        }
      }

      // 2. Motore Lattosio/Latte esistente (multilingua + gestione "senza lattosio", "delattosato", ecc.)
      if (LactoseChecker.checkLactose(analysisSource, const [])) {
        addCanonical('milk');
      }

      // 3. Altri allergeni su singole parole (escludendo "senza X", "X-free", ecc.)
      final String sanitizedGeneral = GlutenRules.sanitizeForLactose(
        GlutenRules.sanitizeForGluten(analysisSource.toLowerCase()),
      ).replaceAll(_negatedAllergenRegex, ' ');

      for (final entry in AllergenCanonicalizer.allergenCanonical.entries) {
        final canonical = entry.value;
        if (_glutenKeys.contains(canonical) || canonical == 'milk') {
          continue;
        }
        final keyword = entry.key.toLowerCase();
        if (keyword.length < 3 || keyword.contains('-and-')) continue;

        if (GlutenRules.containsKeyword(sanitizedGeneral, keyword)) {
          addCanonical(canonical);
        }
      }

      // Derivati comuni dell'uovo non presenti come parola "uovo/uova"
      for (final eggDerivative in const [
        'tuorlo',
        'albume',
        'ovoprodotto',
        'ovoprodotti',
        'egg yolk',
        'egg white',
      ]) {
        if (GlutenRules.containsKeyword(sanitizedGeneral, eggDerivative)) {
          addCanonical('egg');
          break;
        }
      }
    }

    return OcrPrefillResult(
      ingredientsText: ingredients,
      detectedAllergens: detectedAllergens,
    );
  }
}
