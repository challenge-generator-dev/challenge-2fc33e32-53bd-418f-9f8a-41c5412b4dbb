sealed class OrdersFailure implements Exception {
  final String message;
  final String? code;
  final String? requestId;

  const OrdersFailure(
    this.message, {
    this.code,
    this.requestId,
  });

  @override
  String toString() {
    final metadata = <String>[
      if (code != null && code!.trim().isNotEmpty) 'code: $code',
      if (requestId != null && requestId!.trim().isNotEmpty)
        'requestId: $requestId',
    ];
    final suffix = metadata.isEmpty ? '' : ' (${metadata.join(', ')})';
    return '$runtimeType: $message$suffix';
  }
}

final class NetworkFailure extends OrdersFailure {
  final Object? cause;

  const NetworkFailure([
    String message = 'No fue posible conectar con el servicio de pedidos.',
    this.cause,
  ]) : super(message);
}

final class TimeoutFailure extends OrdersFailure {
  final Duration? timeout;

  const TimeoutFailure([
    String message = 'El servicio de pedidos tardó demasiado en responder.',
    this.timeout,
  ]) : super(message);
}

final class AuthenticationFailure extends OrdersFailure {
  const AuthenticationFailure([
    String message = 'La sesión no es válida o ha expirado.',
    String? code,
    String? requestId,
  ]) : super(message, code: code, requestId: requestId);
}

final class AuthorizationFailure extends OrdersFailure {
  const AuthorizationFailure([
    String message = 'No tienes permisos para realizar esta operación.',
    String? code,
    String? requestId,
  ]) : super(message, code: code, requestId: requestId);
}

final class ValidationFailure extends OrdersFailure {
  final List<String> _errors;
  final Map<String, List<String>> fieldErrors;

  const ValidationFailure([
    String message = 'La solicitud contiene datos que no son válidos.',
    List<String> errors = const <String>[],
  ])  : _errors = errors,
        fieldErrors = const <String, List<String>>{},
        super(message);

  const ValidationFailure.withDetails(
    String message, {
    List<String> errors = const <String>[],
    this.fieldErrors = const <String, List<String>>{},
    String? code,
    String? requestId,
  })  : _errors = errors,
        super(message, code: code, requestId: requestId);

  List<String> get errors => List<String>.unmodifiable(_errors);

  List<String> get details => errors;
}

final class NotFoundFailure extends OrdersFailure {
  final String? orderId;

  const NotFoundFailure([
    String message = 'El pedido solicitado no existe.',
    this.orderId,
  ]) : super(message);
}

final class ConflictFailure extends OrdersFailure {
  const ConflictFailure([
    String message =
        'La operación entra en conflicto con el estado actual del pedido.',
    String? code,
    String? requestId,
  ]) : super(message, code: code, requestId: requestId);
}

final class ServerFailure extends OrdersFailure {
  final int? statusCode;

  const ServerFailure([
    String message = 'El servicio de pedidos no está disponible.',
    this.statusCode,
    String? code,
    String? requestId,
  ]) : super(message, code: code, requestId: requestId);
}

typedef OrdersNetworkFailure = NetworkFailure;
typedef OrdersTimeoutFailure = TimeoutFailure;
typedef OrdersAuthenticationFailure = AuthenticationFailure;
typedef OrdersAuthorizationFailure = AuthorizationFailure;
typedef OrdersValidationFailure = ValidationFailure;
typedef OrdersNotFoundFailure = NotFoundFailure;
typedef OrdersConflictFailure = ConflictFailure;
typedef OrdersServerFailure = ServerFailure;
typedef OrderNotFoundFailure = NotFoundFailure;
typedef UnauthenticatedFailure = AuthenticationFailure;
typedef UnauthorizedFailure = AuthorizationFailure;
typedef ForbiddenFailure = AuthorizationFailure;
typedef RequestTimeoutFailure = TimeoutFailure;