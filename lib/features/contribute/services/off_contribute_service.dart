// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'dart:convert';
import 'dart:typed_data';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

import '../../../core/network/off_api_client.dart';
import '../../../models/models.dart';
import '../../../services/database/local_cache_service.dart';
import '../../../services/database/off_product_parser.dart';

enum ContributeErrorType {
  unauthorized,
  conflict,
  rateLimited,
  network,
  generic,
}

class ContributeException implements Exception {
  final ContributeErrorType type;
  final String message;

  const ContributeException(this.type, this.message);

  @override
  String toString() => 'ContributeException($type): $message';
}

class OffContributeService {
  /// Invia un nuovo prodotto a Open Food Facts passando dal Worker `off-proxy/`,
  /// invalida la cache locale per il barcode e ricarica il prodotto aggiornato
  /// dall'endpoint configurato (Staging `.net` o Produzione `.org`).
  static Future<Product> submitAndReloadProduct({
    required String barcode,
    required String productName,
    required String brands,
    required String quantity,
    required String ingredientsText,
    required List<String> allergensAndTraces,
    required bool isGlutenFree,
    required bool ccBySaAccepted,
    required Uint8List frontImageBytes,
    required Uint8List ingredientsImageBytes,
    required UserSettings userSettings,
    FirebaseAuth? auth,
    http.Client? client,
  }) async {
    final firebaseAuth = auth ?? FirebaseAuth.instance;
    final user = firebaseAuth.currentUser;
    if (user == null || user.isAnonymous) {
      throw const ContributeException(
        ContributeErrorType.unauthorized,
        'User must be signed in to contribute.',
      );
    }

    final String? idToken = await user.getIdToken(true);
    if (idToken == null || idToken.isEmpty) {
      throw const ContributeException(
        ContributeErrorType.unauthorized,
        'Unable to retrieve Firebase ID token.',
      );
    }

    final String baseUrl = OffApiClient.contributeProxyBaseUrl.replaceAll(
      RegExp(r'/+$'),
      '',
    );
    final Uri uri = Uri.parse('$baseUrl/v1/off/contribute');

    final request = http.MultipartRequest('POST', uri);
    request.headers['Authorization'] = 'Bearer $idToken';
    request.headers['Accept'] = 'application/json';

    final String lc = userSettings.preferredLanguage.isNotEmpty
        ? userSettings.preferredLanguage
        : 'it';

    request.fields['barcode'] = barcode;
    request.fields['product_name'] = productName.trim();
    request.fields['brands'] = brands.trim();
    if (quantity.trim().isNotEmpty) {
      request.fields['quantity'] = quantity.trim();
    }
    request.fields['ingredients_text'] = ingredientsText.trim();
    if (allergensAndTraces.isNotEmpty) {
      final joined = allergensAndTraces.join(', ');
      request.fields['allergens'] = joined;
      request.fields['traces'] = joined;
    }
    request.fields['gluten_free'] = isGlutenFree ? 'true' : 'false';
    request.fields['cc_by_sa'] = ccBySaAccepted ? 'true' : 'false';
    request.fields['lc'] = lc;
    request.fields['app_version'] = '1.8.0';

    request.files.add(
      http.MultipartFile.fromBytes(
        'front',
        frontImageBytes,
        filename: 'front_$barcode.jpg',
      ),
    );
    request.files.add(
      http.MultipartFile.fromBytes(
        'ingredients',
        ingredientsImageBytes,
        filename: 'ingredients_$barcode.jpg',
      ),
    );

    final http.StreamedResponse streamedResponse;
    try {
      if (client != null) {
        streamedResponse = await client
            .send(request)
            .timeout(const Duration(seconds: 30));
      } else {
        streamedResponse = await request.send().timeout(
          const Duration(seconds: 30),
        );
      }
    } catch (e) {
      throw ContributeException(
        ContributeErrorType.network,
        'Network error during upload: $e',
      );
    }

    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 401 || response.statusCode == 403) {
      throw ContributeException(
        ContributeErrorType.unauthorized,
        'HTTP ${response.statusCode}',
      );
    }
    if (response.statusCode == 409) {
      throw ContributeException(
        ContributeErrorType.conflict,
        'HTTP 409: product already exists',
      );
    }
    if (response.statusCode == 429) {
      throw ContributeException(
        ContributeErrorType.rateLimited,
        'HTTP 429: rate limited',
      );
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ContributeException(
        ContributeErrorType.generic,
        'HTTP ${response.statusCode}: ${response.body}',
      );
    }

    // 1. Invalida cache locale per il barcode
    await LocalCacheService.invalidateProductByBarcode(barcode);

    // 2. Ricarica il prodotto dall'endpoint configurato (Staging/Prod, no-cache)
    try {
      final reloadRes = await OffApiClient.getProduct(
        barcode,
        timeout: const Duration(seconds: 10),
        client: client,
        useStaging: OffApiClient.contributeUseStaging,
        bypassCache: true,
      );

      if (reloadRes.statusCode == 200) {
        final decoded = json.decode(reloadRes.body);
        if (decoded is Map<String, dynamic> &&
            decoded['status'] == 1 &&
            decoded['product'] is Map<String, dynamic>) {
          final parsed = OffProductParser.parseProduct(
            barcode,
            decoded['product'] as Map<String, dynamic>,
            userSettings,
          );
          await LocalCacheService.upsertLocalProduct(parsed);
          return parsed;
        }
      }
    } catch (_) {
      // Fallback locale immediato sotto se la propagazione OFF impiega qualche ms
    }

    // Fallback deterministico coerente con i dati appena salvati su OFF
    final nowIso = DateTime.now().toIso8601String();
    final fallbackProduct = Product(
      barcode: barcode,
      nameMap: {lc: productName.trim()},
      brandMap: {lc: brands.trim()},
      ingredientsMap: {lc: ingredientsText.trim()},
      allergensMap: {lc: allergensAndTraces},
      labelsTags: isGlutenFree ? const ['en:gluten-free'] : const [],
      tracesTags: allergensAndTraces,
      lastUpdated: nowIso,
      fetchedFromOffAt: nowIso,
    );
    await LocalCacheService.upsertLocalProduct(fallbackProduct);
    return fallbackProduct;
  }
}
