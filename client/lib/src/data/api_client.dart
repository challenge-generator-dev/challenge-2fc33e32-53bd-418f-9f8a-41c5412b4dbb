import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

typedef BearerTokenProvider = FutureOr<String?> Function();

class ApiResponse {
  final int statusCode;
  final String body;
  final Map<String, String> headers;

  const ApiResponse({
    required this.statusCode,
    required this.body,
    this.headers = const <String, String>{},
  });

  bool get isSuccess => statusCode >= 200 && statusCode < 300;

  bool get isError => !isSuccess;

  bool get hasBody => body.trim().isNotEmpty;

  @override
  String toString() {
    return 'ApiResponse(statusCode: $statusCode, bodyLength: ${body.length})';
  }
}

class ApiClient {
  final ApiConfig _config;
  final BearerTokenProvider? _tokenProvider;
  final http.Client _httpClient;

  ApiClient({
    required ApiConfig config,
    BearerTokenProvider? tokenProvider,
    http.Client? httpClient,
    http.Client? client,
  })  : _config = config,
        _tokenProvider = tokenProvider,
        _httpClient = httpClient ?? client ?? http.Client();

  Future<ApiResponse> get(String path) {
    return _send('GET', path);
  }

  Future<ApiResponse> post(String path, {Object? body}) {
    return _send('POST', path, body: body);
  }

  Future<ApiResponse> put(String path, {Object? body}) {
    return _send('PUT', path, body: body);
  }

  Future<ApiResponse> delete(String path) {
    return _send('DELETE', path);
  }

  Future<ApiResponse> _send(
    String method,
    String path, {
    Object? body,
  }) async {
    final authorization = await _readAuthorization();
    final encodedBody = body == null ? null : _encodeBody(body);

    return _execute(
      method: method,
      uri: _resolve(path),
      encodedBody: encodedBody,
      authorization: authorization,
    ).timeout(_config.requestTimeout);
  }

  Future<ApiResponse> _execute({
    required String method,
    required Uri uri,
    required String? encodedBody,
    required String? authorization,
  }) async {
    final request = http.Request(method, uri);
    request.headers.addAll(<String, String>{
      'Accept': 'application/json',
      if (encodedBody != null) 'Content-Type': 'application/json',
      if (authorization != null) 'Authorization': authorization,
    });

    if (encodedBody != null) {
      request.bodyBytes = utf8.encode(encodedBody);
    }

    final streamedResponse = await _httpClient.send(request);
    final response = await http.Response.fromStream(streamedResponse);

    return ApiResponse(
      statusCode: response.statusCode,
      body: response.body,
      headers: response.headers,
    );
  }

  Future<String?> _readAuthorization() async {
    final provider = _tokenProvider;
    if (provider == null) {
      return null;
    }

    final token = await provider();
    if (token == null) {
      return null;
    }

    final normalized = token.trim();
    if (normalized.isEmpty) {
      return null;
    }

    final hasBearerPrefix = normalized.length >= 7 &&
        normalized.substring(0, 7).toLowerCase() == 'bearer ';
    return hasBearerPrefix ? normalized : 'Bearer $normalized';
  }

  Uri _resolve(String path) {
    final base = _config.baseUri;
    final basePath = base.path.endsWith('/') ? base.path : '${base.path}/';
    final trimmedPath = path.trim();
    final relativePath = trimmedPath.startsWith('/')
        ? trimmedPath.substring(1)
        : trimmedPath;
    final combinedPath = '$basePath$relativePath';

    return base.replace(path: combinedPath);
  }

  String _encodeBody(Object body) {
    if (body is String) {
      return body;
    }

    return jsonEncode(
      body,
      toEncodable: (value) {
        final dynamic jsonValue = (value as dynamic).toJson();
        return jsonValue as Object?;
      },
    );
  }
}