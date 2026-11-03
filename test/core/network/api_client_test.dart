import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:top_dub/core/network/api_client.dart';

void main() {
  ApiClient client(MockClientHandler handler) =>
      ApiClient(baseUri: Uri.parse('http://localhost:8000'), httpClient: MockClient(handler));

  test('buildUri drops empty values and repeats list keys', () {
    final uri = client((_) async => http.Response('{}', 200)).buildUri('/jobs/search', {
      'q': 'python',
      'workplace': ['remote', 'hybrid'],
      'experience': <String>[],
      'exclude': '  ',
      'salary_min': null,
      'pages': 2,
    });
    expect(uri.path, '/jobs/search');
    expect(uri.queryParametersAll, {
      'q': ['python'],
      'workplace': ['remote', 'hybrid'],
      'pages': ['2'],
    });
  });

  test('decodes UTF-8 JSON', () async {
    final api = client((_) async => http.Response.bytes(utf8.encode('{"price": "€2,300"}'), 200));
    expect(await api.getJson('/x'), {'price': '€2,300'});
  });

  test('maps 502 to upstream with the backend detail', () async {
    final api = client((_) async => http.Response('{"detail": "MyHome changed its layout"}', 502));
    await expectLater(
      api.getJson('/rentals/search'),
      throwsA(isA<ApiException>()
          .having((e) => e.type, 'type', ApiErrorType.upstream)
          .having((e) => e.detail, 'detail', 'MyHome changed its layout')),
    );
  });

  test('maps 422 validation lists to badRequest', () async {
    final api = client((_) async => http.Response(
          '{"detail": [{"loc": ["query", "pages"], "msg": "less than or equal to 10"}]}',
          422,
        ));
    await expectLater(
      api.getJson('/rentals/search'),
      throwsA(isA<ApiException>()
          .having((e) => e.type, 'type', ApiErrorType.badRequest)
          .having((e) => e.detail, 'detail', 'pages: less than or equal to 10')),
    );
  });

  test('maps connection errors to network', () async {
    final api = client((_) async => throw http.ClientException('Connection refused'));
    await expectLater(
      api.getJson('/health'),
      throwsA(isA<ApiException>().having((e) => e.type, 'type', ApiErrorType.network)),
    );
  });

  test('maps slow responses to timeout', () async {
    final api = ApiClient(
      baseUri: Uri.parse('http://localhost:8000'),
      timeout: const Duration(milliseconds: 10),
      httpClient: MockClient((_) => Future.delayed(const Duration(seconds: 1), () => http.Response('{}', 200))),
    );
    await expectLater(
      api.getJson('/health'),
      throwsA(isA<ApiException>().having((e) => e.type, 'type', ApiErrorType.timeout)),
    );
  });
}
