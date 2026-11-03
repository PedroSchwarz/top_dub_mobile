import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

enum ApiErrorType { network, timeout, badRequest, notFound, upstream, server, invalidResponse }

class ApiException implements Exception {
  const ApiException(this.type, {this.statusCode, this.detail});

  final ApiErrorType type;
  final int? statusCode;

  /// The backend's `detail` message (FastAPI's HTTPException body), when it sent one.
  final String? detail;

  @override
  String toString() => 'ApiException($type, status: $statusCode, detail: $detail)';
}

/// Thin wrapper over `package:http` for the top_dub backend. Returns decoded JSON
/// and throws only [ApiException].
class ApiClient {
  ApiClient({
    required Uri baseUri,
    http.Client? httpClient,
    // Scraping is slow on a cold cache (about a second per listing page), so allow a long wait.
    this.timeout = const Duration(minutes: 3),
  }) : _baseUri = baseUri,
       _http = httpClient ?? http.Client();

  final Uri _baseUri;
  final http.Client _http;
  final Duration timeout;

  Future<Map<String, dynamic>> getJson(String path, {Map<String, Object?> query = const {}}) async {
    final uri = buildUri(path, query);
    final http.Response response;
    try {
      response = await _http.get(uri, headers: const {'Accept': 'application/json'}).timeout(timeout);
    } on TimeoutException {
      throw const ApiException(ApiErrorType.timeout);
    } on http.ClientException catch (e) {
      throw ApiException(ApiErrorType.network, detail: e.message);
    }

    final body = _decode(response);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (body is Map<String, dynamic>) return body;
      throw ApiException(ApiErrorType.invalidResponse, statusCode: response.statusCode);
    }
    throw ApiException(
      switch (response.statusCode) {
        400 || 422 => ApiErrorType.badRequest,
        404 => ApiErrorType.notFound,
        502 || 503 || 504 => ApiErrorType.upstream,
        _ => ApiErrorType.server,
      },
      statusCode: response.statusCode,
      detail: _detail(body),
    );
  }

  /// Drops null and empty values; iterables become repeated keys (`workplace=a&workplace=b`).
  Uri buildUri(String path, Map<String, Object?> query) {
    final params = <String, dynamic>{};
    for (final MapEntry(:key, :value) in query.entries) {
      switch (value) {
        case null:
          continue;
        case final Iterable<Object?> values:
          final list = [for (final v in values) if (v != null) '$v'];
          if (list.isNotEmpty) params[key] = list;
        case final String s when s.trim().isEmpty:
          continue;
        default:
          params[key] = '$value';
      }
    }
    final basePath = _baseUri.path.endsWith('/') ? _baseUri.path.substring(0, _baseUri.path.length - 1) : _baseUri.path;
    return _baseUri.replace(path: '$basePath$path', queryParameters: params.isEmpty ? null : params);
  }

  static Object? _decode(http.Response response) {
    if (response.bodyBytes.isEmpty) return null;
    try {
      return jsonDecode(utf8.decode(response.bodyBytes));
    } on FormatException {
      if (response.statusCode >= 200 && response.statusCode < 300) {
        throw ApiException(ApiErrorType.invalidResponse, statusCode: response.statusCode);
      }
      return null;
    }
  }

  static String? _detail(Object? body) => switch (body) {
    {'detail': final String d} => d,
    // 422 validation errors: a list of {loc, msg, ...}
    {'detail': final List<Object?> items} => items
        .whereType<Map<String, dynamic>>()
        .map((e) => '${(e['loc'] as List?)?.last ?? ''}: ${e['msg'] ?? ''}')
        .join('; '),
    _ => null,
  };

  void close() => _http.close();
}
