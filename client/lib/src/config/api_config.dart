final class ApiConfig {
  static const String baseUrlDefine = 'API_BASE_URL';
  static const String timeoutDefine = 'API_TIMEOUT_SECONDS';
  static const int defaultTimeoutSeconds = 20;
  static const int minimumTimeoutSeconds = 1;
  static const int maximumTimeoutSeconds = 120;

  final Uri baseUri;
  final Duration timeout;

  const ApiConfig._({
    required this.baseUri,
    required this.timeout,
  });

  factory ApiConfig.fromEnvironment() {
    const rawBaseUrl = String.fromEnvironment(baseUrlDefine);
    const rawTimeout = String.fromEnvironment(
      timeoutDefine,
      defaultValue: '$defaultTimeoutSeconds',
    );

    return ApiConfig.fromValues(
      baseUrl: rawBaseUrl,
      timeoutInSeconds: rawTimeout,
    );
  }

  factory ApiConfig.fromValues({
    required String baseUrl,
    String timeoutInSeconds = '$defaultTimeoutSeconds',
  }) {
    return ApiConfig._(
      baseUri: _parseBaseUri(baseUrl),
      timeout: Duration(seconds: _parseTimeout(timeoutInSeconds)),
    );
  }

  String get baseUrl => baseUri.toString();

  Duration get requestTimeout => timeout;

  int get timeoutInSeconds => timeout.inSeconds;

  Uri resolve(
    String path, {
    Map<String, String>? queryParameters,
  }) {
    if (path.trim().isEmpty) {
      throw ArgumentError.value(path, 'path', 'La ruta no puede estar vacía.');
    }

    final relativeUri = Uri.parse(path);
    if (relativeUri.hasScheme ||
        relativeUri.hasAuthority ||
        relativeUri.hasFragment) {
      throw ArgumentError.value(
        path,
        'path',
        'La ruta debe ser relativa y no puede contener un fragmento.',
      );
    }

    final baseSegments = baseUri.pathSegments
        .where((segment) => segment.isNotEmpty)
        .toList(growable: false);
    final relativeSegments = relativeUri.pathSegments
        .where((segment) => segment.isNotEmpty)
        .toList(growable: false);

    return baseUri.replace(
      pathSegments: <String>[...baseSegments, ...relativeSegments],
      queryParameters: queryParameters,
    );
  }

  static Uri _parseBaseUri(String rawValue) {
    final normalized = rawValue.trim();
    if (normalized.isEmpty) {
      throw const FormatException(
        'API_BASE_URL no está configurada. Defínela con --dart-define.',
      );
    }

    final uri = Uri.tryParse(normalized);
    if (uri == null || !uri.isAbsolute || uri.host.trim().isEmpty) {
      throw const FormatException(
        'API_BASE_URL debe ser una URI absoluta con un host válido.',
      );
    }
    if (uri.scheme.toLowerCase() != 'https') {
      throw const FormatException(
        'API_BASE_URL debe utilizar HTTPS para proteger los pedidos.',
      );
    }
    if (uri.userInfo.isNotEmpty) {
      throw const FormatException(
        'API_BASE_URL no puede incluir credenciales embebidas.',
      );
    }
    if (uri.hasQuery || uri.hasFragment) {
      throw const FormatException(
        'API_BASE_URL no puede incluir parámetros de consulta ni fragmentos.',
      );
    }

    return uri;
  }

  static int _parseTimeout(String rawValue) {
    final normalized = rawValue.trim();
    final seconds = int.tryParse(normalized);

    if (seconds == null) {
      throw const FormatException(
        'API_TIMEOUT_SECONDS debe ser un número entero de segundos.',
      );
    }
    if (seconds < minimumTimeoutSeconds ||
        seconds > maximumTimeoutSeconds) {
      throw FormatException(
        'API_TIMEOUT_SECONDS debe estar entre $minimumTimeoutSeconds y '
        '$maximumTimeoutSeconds segundos.',
      );
    }

    return seconds;
  }

  @override
  String toString() {
    return 'ApiConfig(baseUri: $baseUri, timeout: ${timeout.inSeconds}s)';
  }
}