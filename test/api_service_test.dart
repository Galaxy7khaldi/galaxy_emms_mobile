import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:galaxy_emms_mobile/core/service/api_client.dart';
import 'package:galaxy_emms_mobile/core/service/api_service.dart';

void main() {
  late ApiClient client;
  late ApiService api;
  late _RecordingAdapter adapter;

  setUp(() {
    adapter = _RecordingAdapter();
    client = ApiClient(baseUrl: 'https://example.com/api');
    client.dio.httpClientAdapter = adapter;
    api = ApiService(client);
  });

  tearDown(() => client.close());

  test(
    'requests preserve URL, query, authentication and typed response',
    () async {
      client.setAuthToken('first');
      final response = await api.get<Map<String, dynamic>>(
        'users',
        queryParameters: {'page': 2},
      );
      expect(
        adapter.requests.last.uri.toString(),
        'https://example.com/api/users?page=2',
      );
      expect(adapter.requests.last.headers['Authorization'], 'Bearer first');
      expect(response.data, {'ok': true});
      expect(response.statusCode, 200);

      client.setAuthToken('second');
      await api.get<dynamic>('users');
      expect(adapter.requests.last.headers['Authorization'], 'Bearer second');

      client.setAuthToken(null);
      await api.get<dynamic>('users');
      expect(
        adapter.requests.last.headers.containsKey('Authorization'),
        isFalse,
      );
    },
  );

  test('write operations forward HTTP methods and payloads', () async {
    final payload = {'name': 'Example'};
    await api.post<dynamic>('users', data: payload);
    await api.put<dynamic>('users/1', data: payload);
    await api.patch<dynamic>('users/1', data: payload);
    await api.delete<dynamic>('users/1', data: payload);

    expect(adapter.requests.map((request) => request.method), [
      'POST',
      'PUT',
      'PATCH',
      'DELETE',
    ]);
    expect(
      adapter.requests.every((request) => request.data == payload),
      isTrue,
    );
  });

  test('HTTP errors remain available for existing failure mapping', () async {
    adapter.statusCode = 401;
    await expectLater(
      api.get<dynamic>('users'),
      throwsA(
        isA<DioException>()
            .having((error) => error.type, 'type', DioExceptionType.badResponse)
            .having((error) => error.response?.statusCode, 'statusCode', 401),
      ),
    );
  });

  test('cancelled requests do not reach the adapter', () async {
    final token = CancelToken()..cancel('Cancelled by user');
    await expectLater(
      api.get<dynamic>('users', cancelToken: token),
      throwsA(
        isA<DioException>().having(
          (error) => error.type,
          'type',
          DioExceptionType.cancel,
        ),
      ),
    );
    expect(adapter.requests, isEmpty);
  });
}

class _RecordingAdapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];
  int statusCode = 200;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      '{"ok":true}',
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
