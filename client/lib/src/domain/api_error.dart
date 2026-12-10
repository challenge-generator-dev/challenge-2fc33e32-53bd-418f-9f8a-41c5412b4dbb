class ApiError implements Exception {
  final String code;
  final String message;
  final String? requestId;

  const ApiError({
    required this.code,
    required this.message,
    this.requestId,
  });

  factory ApiError.fromJson(Map<String, Object?> json) {
    final rawCode = json['code'];
    final rawMessage = json['message'];
    final rawRequestId = json['requestId'];

    if (rawCode is! String || rawCode.trim().isEmpty) {
      throw const FormatException(
        'El error de la API no contiene un código válido.',
      );
    }
    if (rawMessage is! String || rawMessage.trim().isEmpty) {
      throw const FormatException(
        'El error de la API no contiene un mensaje válido.',
      );
    }
    if (rawRequestId != null && rawRequestId is! String) {
      throw const FormatException(
        'El identificador requestId del error debe ser texto.',
      );
    }

    return ApiError(
      code: rawCode,
      message: rawMessage,
      requestId: rawRequestId as String?,
    );
  }

  Map<String, Object?> toJson() {
    final body = <String, Object?>{
      'code': code,
      'message': message,
    };

    final currentRequestId = requestId;
    if (currentRequestId != null) {
      body['requestId'] = currentRequestId;
    }

    return body;
  }

  bool get hasRequestId {
    final currentRequestId = requestId;
    return currentRequestId != null && currentRequestId.trim().isNotEmpty;
  }

  ApiError copyWith({
    String? code,
    String? message,
    String? requestId,
  }) {
    return ApiError(
      code: code ?? this.code,
      message: message ?? this.message,
      requestId: requestId ?? this.requestId,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ApiError &&
            other.code == code &&
            other.message == message &&
            other.requestId == requestId;
  }

  @override
  int get hashCode => Object.hash(code, message, requestId);

  @override
  String toString() {
    final requestDescription = hasRequestId ? ', requestId: $requestId' : '';
    return 'ApiError(code: $code, message: $message$requestDescription)';
  }
}