// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:http/http.dart' as http;

class OffApiClient {
  static const String _userAgent =
      'GlutiEnd/1.0 (https://glutiend.github.io; supporto-glutiend@googlegroups.com)';

  // ===========================================================================
  // MODALITÀ STAGING OBBLIGATORIA PER CONTRIBUZIONE PRODOTTI
  // ===========================================================================
  // Per passare in produzione, imposta `contributeUseStaging = false` in modo
  // che il ricaricamento post-invio punti a `world.openfoodfacts.org`.
  static const bool contributeUseStaging = true;

  static const String _defaultProxyBaseUrl =
      'https://glutiend-off-proxy.glutiend.workers.dev';

  static const String _webProxyBaseUrl = String.fromEnvironment(
    'OFF_PROXY_BASE_URL',
    defaultValue: '',
  );

  static String get contributeProxyBaseUrl {
    final trimmed = _webProxyBaseUrl.trim();
    return trimmed.isNotEmpty ? trimmed : _defaultProxyBaseUrl;
  }

  @visibleForTesting
  static http.Client? mockClient;

  static Map<String, String> _headers({
    bool? isWebOverride,
    bool bypassCache = false,
  }) {
    final bool web = isWebOverride ?? kIsWeb;
    if (web) {
      return bypassCache
          ? const {'Accept': 'application/json', 'Cache-Control': 'no-cache'}
          : const {'Accept': 'application/json'};
    }

    return bypassCache
        ? const {
            'User-Agent': _userAgent,
            'Accept': 'application/json',
            'Cache-Control': 'no-cache',
          }
        : const {'User-Agent': _userAgent, 'Accept': 'application/json'};
  }

  static Uri _buildProductUri(
    String barcode, {
    Map<String, String>? query,
    bool? isWebOverride,
    String? proxyBaseUrlOverride,
    bool useStaging = false,
  }) {
    final bool web = isWebOverride ?? kIsWeb;
    final path = '/api/v2/product/$barcode.json';

    if (web) {
      final String proxy = (proxyBaseUrlOverride ?? _webProxyBaseUrl).trim();
      assert(
        proxy.isNotEmpty,
        'OFF_PROXY_BASE_URL must be set via --dart-define for web builds. '
        'Run: flutter build web --dart-define=OFF_PROXY_BASE_URL=https://your-proxy.workers.dev',
      );
      if (proxy.isEmpty) {
        throw StateError(
          'OFF_PROXY_BASE_URL is not configured. '
          'Pass --dart-define=OFF_PROXY_BASE_URL=<url> when building for web.',
        );
      }
      final String fullUrl = proxy.endsWith('/') || proxy.contains('?')
          ? '$proxy$path'
          : '$proxy/$path';
      return Uri.parse(fullUrl).replace(queryParameters: query);
    }

    final host = useStaging ? 'world.openfoodfacts.net' : 'world.openfoodfacts.org';
    return Uri.https(host, path, query);
  }

  static const Duration defaultTimeout = Duration(seconds: 4);
  static const int maxRetries = 0;

  static Future<http.Response> getProduct(
    String barcode, {
    List<String>? fields,
    Duration? timeout,
    http.Client? client,
    bool useStaging = false,
    bool bypassCache = false,
    @visibleForTesting bool? isWebOverride,
    @visibleForTesting String? proxyBaseUrlOverride,
  }) async {
    final effectiveTimeout = timeout ?? defaultTimeout;
    final Map<String, String> queryMap = {};
    if (fields != null && fields.isNotEmpty) {
      queryMap['fields'] = fields.join(',');
    }
    if (bypassCache) {
      queryMap['fresh'] = '1';
    }
    final query = queryMap.isEmpty ? null : queryMap;

    final uri = _buildProductUri(
      barcode,
      query: query,
      isWebOverride: isWebOverride,
      proxyBaseUrlOverride: proxyBaseUrlOverride,
      useStaging: useStaging,
    );
    final headers = _headers(
      isWebOverride: isWebOverride,
      bypassCache: bypassCache,
    );

    for (int attempt = 0; attempt <= maxRetries; attempt++) {
      try {
        final effectiveClient = client ?? mockClient;
        final request = effectiveClient != null
            ? effectiveClient.get(uri, headers: headers)
            : http.get(uri, headers: headers);
        return await request.timeout(effectiveTimeout);
      } catch (e) {
        if (attempt < maxRetries) {
          await Future.delayed(Duration(seconds: 1 + attempt));
          continue;
        }
        rethrow;
      }
    }
    throw StateError('Unreachable: retry loop terminated without return or throw');
  }
}
