import 'package:dio/dio.dart';

/// Configures one reusable HTTP connection for the application.
class ApiClient {
  ApiClient({
    required String baseUrl,
    Dio? dio,
    Duration connectTimeout = const Duration(seconds: 30),
    Duration sendTimeout = const Duration(seconds: 30),
    Duration receiveTimeout = const Duration(seconds: 30),
    Map<String, dynamic>? headers,
    List<Interceptor> interceptors = const [],
  }) : _dio = dio ?? Dio() {
    final uri = Uri.tryParse(baseUrl);
    if (uri == null ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.hasQuery ||
        uri.hasFragment) {
      throw ArgumentError.value(baseUrl, 'baseUrl', 'Expected an HTTP(S) URL');
    }

    _dio.options
      ..baseUrl = baseUrl.endsWith('/') ? baseUrl : '$baseUrl/'
      ..connectTimeout = connectTimeout
      ..sendTimeout = sendTimeout
      ..receiveTimeout = receiveTimeout;
    _dio.options.headers.addAll({'Accept': 'application/json', ...?headers});
    _dio.interceptors.addAll(interceptors);
  }

  final Dio _dio;

  Dio get dio => _dio;

  /// Applies to subsequent requests. Pass null to clear authentication.
  void setAuthToken(String? token) {
    final value = token?.trim();
    _dio.options.headers.remove('Authorization');
    if (value != null && value.isNotEmpty) {
      _dio.options.headers['Authorization'] = 'Bearer $value';
    }
  }

  /// Call when this client is no longer needed, not after each request.
  void close({bool force = false}) => _dio.close(force: force);
}
