// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

// =============================================================================
// CONFIGURAZIONE ENDPOINT OPEN FOOD FACTS (STAGING vs PRODUZIONE)
// =============================================================================
// ATTENZIONE: Attualmente configurato in modalità STAGING (.net) per i test.
// Per passare in PRODUZIONE (.org), sostituisci 'https://world.openfoodfacts.net'
// con 'https://world.openfoodfacts.org' (oppure imposta la variabile OFF_BASE_URL
// in wrangler.toml / Cloudflare Dashboard).
// =============================================================================
const DEFAULT_OFF_BASE_URL = 'https://world.openfoodfacts.net';

const GITHUB_OFFLINE_BASE_URL = 'https://github.com/glutiend/webapp/releases/download/offline-data';
const USER_AGENT = 'GlutiEnd/1.8 (https://glutiend.github.io; supporto-glutiend@googlegroups.com)';
const FIREBASE_JWK_URL = 'https://www.googleapis.com/service_accounts/v1/jwk/securetoken@system.gserviceaccount.com';
const DEFAULT_FIREBASE_PROJECT_ID = 'gscanner-5a2c9';

const MAX_DAILY_SUBMISSIONS = 10;
const BAN_MAX_TTL_SECONDS = 730 * 86400; // 24 mesi max (conformità Privacy Policy § 9.4)
const MIN_IMAGE_BYTES = 5 * 1024; // 5 KB
const MAX_IMAGE_BYTES = 5 * 1024 * 1024; // 5 MB

function buildCorsHeaders(origin = '*') {
  return {
    'Access-Control-Allow-Origin': origin,
    'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
    'Access-Control-Allow-Headers': 'Accept, Content-Type, Authorization',
    'Access-Control-Max-Age': '86400',
    Vary: 'Origin',
  };
}

function jsonResponse(body, status = 200, extraHeaders = {}) {
  return new Response(JSON.stringify(body), {
    status,
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
      ...buildCorsHeaders(),
      ...extraHeaders,
    },
  });
}

function isAllowedProductPath(pathname) {
  return pathname.startsWith('/api/v2/product/') && pathname.endsWith('.json');
}

function isAllowedOfflineDataPath(pathname) {
  return pathname.startsWith('/offline-data/');
}

function base64UrlToUint8Array(base64Url) {
  const padded = base64Url.replace(/-/g, '+').replace(/_/g, '/');
  const padLen = (4 - (padded.length % 4)) % 4;
  const base64 = padded + '='.repeat(padLen);
  const binary = atob(base64);
  const bytes = new Uint8Array(binary.length);
  for (let i = 0; i < binary.length; i++) {
    bytes[i] = binary.charCodeAt(i);
  }
  return bytes;
}

function decodeJwtPart(part) {
  const bytes = base64UrlToUint8Array(part);
  return JSON.parse(new TextDecoder().decode(bytes));
}

async function fetchGoogleJwks() {
  const cache = caches.default;
  const cacheKey = new Request(FIREBASE_JWK_URL, { method: 'GET' });
  try {
    const cached = await cache.match(cacheKey);
    if (cached) {
      return cached.json();
    }
  } catch (_) {}

  const res = await fetch(FIREBASE_JWK_URL, {
    cf: { cacheEverything: true, cacheTtl: 3600 },
  });
  if (!res.ok) {
    throw new Error(`Unable to fetch Google JWKs (${res.status})`);
  }

  const bodyText = await res.text();
  try {
    const cacheControl = res.headers.get('Cache-Control') || 'public, max-age=3600';
    const toCache = new Response(bodyText, {
      headers: {
        'Content-Type': 'application/json',
        'Cache-Control': cacheControl,
      },
    });
    await cache.put(cacheKey, toCache);
  } catch (_) {}
  return JSON.parse(bodyText);
}

async function verifyFirebaseIdToken(authHeader, projectId) {
  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    throw new Error('Missing Bearer token');
  }
  const token = authHeader.slice(7).trim();
  const parts = token.split('.');
  if (parts.length !== 3) {
    throw new Error('Malformed JWT');
  }

  const [headerB64, payloadB64, signatureB64] = parts;
  const header = decodeJwtPart(headerB64);
  const payload = decodeJwtPart(payloadB64);

  if (header.alg !== 'RS256' || !header.kid) {
    throw new Error('Unsupported JWT algorithm or missing kid');
  }

  const jwks = await fetchGoogleJwks();
  const jwk = Array.isArray(jwks.keys)
    ? jwks.keys.find((k) => k.kid === header.kid)
    : null;
  if (!jwk) {
    throw new Error('Matching JWK not found');
  }

  const cryptoKey = await crypto.subtle.importKey(
    'jwk',
    jwk,
    { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' },
    false,
    ['verify'],
  );

  const signedData = new TextEncoder().encode(`${headerB64}.${payloadB64}`);
  const signatureBytes = base64UrlToUint8Array(signatureB64);
  const isValid = await crypto.subtle.verify(
    'RSASSA-PKCS1-v1_5',
    cryptoKey,
    signatureBytes,
    signedData,
  );
  if (!isValid) {
    throw new Error('Invalid JWT signature');
  }

  const nowSec = Math.floor(Date.now() / 1000);
  if (payload.aud !== projectId) {
    throw new Error('Invalid token audience');
  }
  if (payload.iss !== `https://securetoken.google.com/${projectId}`) {
    throw new Error('Invalid token issuer');
  }
  if (typeof payload.sub !== 'string' || payload.sub.length === 0) {
    throw new Error('Missing token subject');
  }
  if (typeof payload.exp !== 'number' || payload.exp <= nowSec) {
    throw new Error('Token expired');
  }
  if (typeof payload.iat !== 'number' || payload.iat > nowSec + 300) {
    throw new Error('Token issued in the future');
  }
  if (payload.firebase?.sign_in_provider === 'anonymous') {
    throw new Error('Anonymous users cannot contribute');
  }

  return { uid: payload.sub };
}

async function sha256Hex(input) {
  const bytes = new TextEncoder().encode(input);
  const hashBuffer = await crypto.subtle.digest('SHA-256', bytes);
  return Array.from(new Uint8Array(hashBuffer))
    .map((b) => b.toString(16).padStart(2, '0'))
    .join('');
}

function getTodayUtcDate() {
  return new Date().toISOString().slice(0, 10);
}

async function handleContribute(request, env) {
  const offBaseUrl = (env.OFF_BASE_URL || DEFAULT_OFF_BASE_URL).replace(/\/+$/, '');
  const projectId = env.FIREBASE_PROJECT_ID || DEFAULT_FIREBASE_PROJECT_ID;

  // 1. Verifica Firebase ID Token
  let uid;
  try {
    const authResult = await verifyFirebaseIdToken(
      request.headers.get('Authorization'),
      projectId,
    );
    uid = authResult.uid;
  } catch (err) {
    return jsonResponse(
      { error: 'unauthorized', message: err.message || 'Invalid authentication token' },
      401,
    );
  }

  // 2. Controllo Ban list & Rate limit per uid su KV (se configurato)
  const kv = env.CONTRIBUTE_KV;
  let rateLimitKey = null;
  let currentCount = 0;

  if (kv) {
    // Le chiavi ban:<uid> vanno inserite con TTL max di 24 mesi
    // (es. `npx wrangler kv key put --binding=CONTRIBUTE_KV "ban:<uid>" "1" --expiration-ttl 63072000`).
    const banRaw = await kv.get(`ban:${uid}`);
    let isBanned = Boolean(banRaw);
    if (banRaw && banRaw.startsWith('{')) {
      try {
        const parsedBan = JSON.parse(banRaw);
        if (typeof parsedBan.expiresAt === 'number' && Date.now() > parsedBan.expiresAt) {
          isBanned = false;
          await kv.delete(`ban:${uid}`);
        }
      } catch (_) {}
    }
    if (isBanned) {
      return jsonResponse(
        { error: 'forbidden', message: 'Account suspended from contributing' },
        403,
      );
    }

    rateLimitKey = `rl:${uid}:${getTodayUtcDate()}`;
    const rawCount = await kv.get(rateLimitKey);
    currentCount = rawCount ? parseInt(rawCount, 10) || 0 : 0;
    if (currentCount >= MAX_DAILY_SUBMISSIONS) {
      return jsonResponse(
        { error: 'rate_limited', message: 'Daily contribution limit reached' },
        429,
      );
    }
  }

  // 3. Parsing e validazione payload multipart
  let formData;
  try {
    formData = await request.formData();
  } catch {
    return jsonResponse(
      { error: 'invalid_request', message: 'Expected multipart/form-data' },
      400,
    );
  }

  const barcode = String(formData.get('barcode') || '').trim();
  const productName = String(formData.get('product_name') || '').trim();
  const brands = String(formData.get('brands') || '').trim();
  const quantity = String(formData.get('quantity') || '').trim();
  const ingredientsText = String(formData.get('ingredients_text') || '').trim();
  const allergens = String(formData.get('allergens') || '').trim();
  const traces = String(formData.get('traces') || '').trim();
  const glutenFree = String(formData.get('gluten_free') || 'false').trim() === 'true';
  const ccBySa = String(formData.get('cc_by_sa') || '').trim() === 'true';
  const lcRaw = String(formData.get('lc') || 'it').trim().toLowerCase();
  const lc = /^[a-z]{2}$/.test(lcRaw) ? lcRaw : 'it';
  const appVersion = String(formData.get('app_version') || '1.8.0').trim();

  const frontFile = formData.get('front');
  const ingredientsFile = formData.get('ingredients');

  if (!/^\d{8,14}$/.test(barcode)) {
    return jsonResponse(
      { error: 'validation_error', message: 'Invalid barcode format (8-14 digits required)' },
      400,
    );
  }
  if (!productName || !brands || !ingredientsText) {
    return jsonResponse(
      { error: 'validation_error', message: 'product_name, brands and ingredients_text are required' },
      400,
    );
  }
  if (!ccBySa) {
    return jsonResponse(
      { error: 'validation_error', message: 'CC-BY-SA consent is required' },
      400,
    );
  }
  if (
    !frontFile ||
    typeof frontFile === 'string' ||
    frontFile.size < MIN_IMAGE_BYTES ||
    frontFile.size > MAX_IMAGE_BYTES
  ) {
    return jsonResponse(
      { error: 'validation_error', message: 'Invalid front image file or size' },
      400,
    );
  }
  if (
    !ingredientsFile ||
    typeof ingredientsFile === 'string' ||
    ingredientsFile.size < MIN_IMAGE_BYTES ||
    ingredientsFile.size > MAX_IMAGE_BYTES
  ) {
    return jsonResponse(
      { error: 'validation_error', message: 'Invalid ingredients image file or size' },
      400,
    );
  }

  // 4. Check anti-sovrascrittura su OFF
  try {
    const checkRes = await fetch(
      `${offBaseUrl}/api/v2/product/${barcode}.json?fields=code,ingredients_text`,
      {
        headers: {
          Accept: 'application/json',
          'User-Agent': USER_AGENT,
        },
      },
    );
    if (checkRes.ok) {
      const checkJson = await checkRes.json();
      const existingIngredients = checkJson?.product?.ingredients_text;
      if (
        checkJson?.status === 1 &&
        typeof existingIngredients === 'string' &&
        existingIngredients.trim().length > 0
      ) {
        return jsonResponse(
          {
            error: 'product_already_exists',
            message: 'Product already has ingredients on Open Food Facts',
          },
          409,
        );
      }
    }
  } catch {
    // Se il check di lettura fallisce temporaneamente, proseguiamo o falliamo in sicurezza
  }

  // 5. Calcola app_uuid pseudonimizzato (zero PII inviate a OFF)
  const appUuidFull = await sha256Hex(`${uid}${env.APP_UUID_SALT || ''}`);
  const appUuid = appUuidFull.slice(0, 32);

  // Credenziali OFF: obbligatorie sia in Staging (.net) sia in Produzione (.org)
  const isStaging = offBaseUrl.includes('openfoodfacts.net');
  const offUserId = env.OFF_USER_ID || '';
  const offPassword = env.OFF_PASSWORD || '';

  if (!offUserId || !offPassword) {
    return jsonResponse(
      { error: 'server_misconfigured', message: 'OFF_USER_ID / OFF_PASSWORD secrets not configured' },
      500,
    );
  }

  // 6. Chiamata A: POST /cgi/product_jqm2.pl (dati testuali)
  const textParams = new URLSearchParams();
  textParams.set('user_id', offUserId);
  textParams.set('password', offPassword);
  textParams.set('code', barcode);
  textParams.set('lc', lc);
  textParams.set('product_name', productName);
  textParams.set(`product_name_${lc}`, productName);
  textParams.set('brands', brands);
  if (quantity) {
    textParams.set('quantity', quantity);
  }
  textParams.set('ingredients_text', ingredientsText);
  textParams.set(`ingredients_text_${lc}`, ingredientsText);
  if (allergens) {
    textParams.set('allergens', allergens);
  }
  if (traces) {
    textParams.set('traces', traces);
  }
  if (glutenFree) {
    textParams.set('labels', 'en:gluten-free');
  }
  textParams.set('app_name', 'GlutiEnd');
  textParams.set('app_version', appVersion);
  textParams.set('app_uuid', appUuid);
  textParams.set('comment', 'Added via GlutiEnd');

  const productRes = await fetch(`${offBaseUrl}/cgi/product_jqm2.pl`, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/x-www-form-urlencoded; charset=utf-8',
      Accept: 'application/json',
      'User-Agent': USER_AGENT,
    },
    body: textParams.toString(),
  });

  let productJson = null;
  const productRawText = await productRes.text();
  try {
    productJson = JSON.parse(productRawText);
  } catch {
    productJson = null;
  }

  if (!productRes.ok || !productJson || productJson.status !== 1) {
    console.error('OFF product_jqm2.pl failed:', productRes.status, productRawText.slice(0, 300));
    const isInvalidCreds = productRawText.includes('Incorrect user name or password');
    return jsonResponse(
      {
        error: 'off_write_failed',
        message: isInvalidCreds
          ? 'Open Food Facts rejected credentials (OFF_USER_ID / OFF_PASSWORD)'
          : 'Open Food Facts rejected the product submission',
        status_verbose:
          productJson?.status_verbose ||
          (isInvalidCreds ? 'Incorrect user name or password (HTTP 403)' : `HTTP ${productRes.status}`),
      },
      502,
    );
  }

  // 7. Chiamate B & C: Upload foto Fronte & Ingredienti in sequenza
  // (product_image_upload.pl riscrive il JSON del prodotto su OFF: in parallelo
  // il secondo upload sovrascriverebbe il riferimento al primo).
  async function uploadImage(fieldPrefix, fileBlob) {
    const fieldName = `${fieldPrefix}_${lc}`;
    const jpegBlob = new Blob([await fileBlob.arrayBuffer()], {
      type: 'image/jpeg',
    });
    const imgForm = new FormData();
    imgForm.append('code', barcode);
    imgForm.append('user_id', offUserId);
    imgForm.append('password', offPassword);
    imgForm.append('imagefield', fieldName);
    imgForm.append('app_name', 'GlutiEnd');
    imgForm.append('app_version', appVersion);
    imgForm.append('app_uuid', appUuid);
    imgForm.append(`imgupload_${fieldName}`, jpegBlob, `${fieldName}.jpg`);

    const res = await fetch(`${offBaseUrl}/cgi/product_image_upload.pl`, {
      method: 'POST',
      headers: {
        Accept: 'application/json',
        'User-Agent': USER_AGENT,
      },
      body: imgForm,
    });

    const text = await res.text();
    let parsed = null;
    try {
      parsed = JSON.parse(text);
    } catch {
      parsed = null;
    }

    if (!res.ok || !parsed || (parsed.status !== 'status ok' && parsed.status !== 1)) {
      throw new Error(
        `Image upload (${fieldName}) failed: ${parsed?.error || parsed?.status || res.status}`,
      );
    }
    return parsed;
  }

  try {
    await uploadImage('front', frontFile);
    await uploadImage('ingredients', ingredientsFile);
  } catch (err) {
    return jsonResponse(
      {
        error: 'off_image_upload_failed',
        message: err.message || 'Image upload failed',
      },
      502,
    );
  }

  // 8. Incrementa rate limit su KV solo a invio riuscito
  if (kv && rateLimitKey) {
    await kv.put(rateLimitKey, String(currentCount + 1), {
      expirationTtl: 86400,
    });
  }

  return jsonResponse({
    ok: true,
    barcode,
    environment: isStaging ? 'staging' : 'production',
  });
}

export default {
  async fetch(request, env = {}) {
    const url = new URL(request.url);

    if (request.method === 'OPTIONS') {
      return new Response(null, {
        status: 204,
        headers: buildCorsHeaders(),
      });
    }

    if (request.method === 'POST' && url.pathname === '/v1/off/contribute') {
      return handleContribute(request, env);
    }

    if (request.method !== 'GET') {
      return new Response('Method not allowed', {
        status: 405,
        headers: {
          ...buildCorsHeaders(),
          Allow: 'GET, POST, OPTIONS',
        },
      });
    }

    if (isAllowedOfflineDataPath(url.pathname)) {
      const fileName = url.pathname.replace('/offline-data/', '');
      const originUrl = new URL(fileName, `${GITHUB_OFFLINE_BASE_URL}/`);
      const upstreamResponse = await fetch(originUrl.toString(), {
        headers: {
          'User-Agent': USER_AGENT,
        },
      });

      const responseHeaders = new Headers(upstreamResponse.headers);
      Object.entries(buildCorsHeaders()).forEach(([key, value]) => {
        responseHeaders.set(key, value);
      });
      responseHeaders.set('Cache-Control', 'public, max-age=86400');

      return new Response(upstreamResponse.body, {
        status: upstreamResponse.status,
        statusText: upstreamResponse.statusText,
        headers: responseHeaders,
      });
    }

    if (!isAllowedProductPath(url.pathname)) {
      return new Response('Not found', {
        status: 404,
        headers: buildCorsHeaders(),
      });
    }

    const offBaseUrl = (env.OFF_BASE_URL || DEFAULT_OFF_BASE_URL).replace(/\/+$/, '');
    const bypassCache =
      url.searchParams.has('fresh') ||
      request.headers.get('Cache-Control') === 'no-cache';

    const originSearchParams = new URLSearchParams(url.search);
    originSearchParams.delete('fresh');
    const qs = originSearchParams.toString();
    const originUrl = new URL(
      qs ? `${url.pathname}?${qs}` : url.pathname,
      offBaseUrl,
    );

    const upstreamResponse = await fetch(originUrl.toString(), {
      headers: {
        Accept: 'application/json',
        'User-Agent': USER_AGENT,
      },
      ...(bypassCache
        ? { cf: { cacheEverything: false } }
        : { cf: { cacheEverything: true, cacheTtl: 3600 } }),
    });

    const responseHeaders = new Headers(upstreamResponse.headers);
    Object.entries(buildCorsHeaders()).forEach(([key, value]) => {
      responseHeaders.set(key, value);
    });
    responseHeaders.set(
      'Cache-Control',
      bypassCache ? 'no-store' : 'public, max-age=3600',
    );

    return new Response(upstreamResponse.body, {
      status: upstreamResponse.status,
      statusText: upstreamResponse.statusText,
      headers: responseHeaders,
    });
  },
};
