import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import '../../lib/src/data/api_client.dart';
import '../../lib/src/data/http_orders_gateway.dart';
import '../../lib/src/domain/create_order_input.dart';
import '../../lib/src/domain/order.dart';
import '../../lib/src/domain/orders_failure.dart';

typedef _RequestHandler = Future<ApiResponse> Function(
  String method,
  String path,
  Map<String, Object?>? body,
);

/// Doble de [ApiClient]: no abre sockets ni conoce la configuración real.
class _FakeApiClient implements ApiClient {
  _FakeApiClient(this._handler);

  final _RequestHandler _handler;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (!invocation.isMethod) {
      return super.noSuchMethod(invocation);
    }

    final arguments = invocation.positionalArguments;
    final path = arguments.isEmpty ? '' : arguments.first as String;

    switch (invocation.memberName) {
      case #get:
        return _handler('GET', path, null);
      case #post:
        return _handler('POST', path, _requestBody(invocation));
      case #put:
        return _handler('PUT', path, _requestBody(invocation));
      case #patch:
        return _handler('PATCH', path, _requestBody(invocation));
      case #delete:
        return _handler('DELETE', path, null);
    }

    return super.noSuchMethod(invocation);
  }

  static Map<String, Object?>? _requestBody(Invocation invocation) {
    if (invocation.positionalArguments.length > 1) {
      return invocation.positionalArguments[1] as Map<String, Object?>?;
    }
    return invocation.namedArguments[#body] as Map<String, Object?>?;
  }
}

class _FakeApiResponse implements ApiResponse {
  _FakeApiResponse(this.statusCode, this.body);

  final int statusCode;
  final String body;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ApiResponse _jsonResponse(int statusCode, Object? payload) {
  return _FakeApiResponse(
    statusCode,
    payload == null ? '' : jsonEncode(payload),
  );
}

Map<String, Object?> _orderJson({
  String orderId = 'order-1',
  String customerId = 'customer-1',
  String status = 'PENDING',
}) {
  return <String, Object?>{
    'orderId': orderId,
    'customerId': customerId,
    'status': status,
    'items': <Object?>[
      <String, Object?>{
        'productId': 'sku-1',
        'quantity': 2,
        'unitPrice': 12.5,
      },
    ],
    'totalAmount': 25.0,
    'currency': 'USD',
    'createdAt': '2024-05-01T10:15:00Z',
    'updatedAt': '2024-05-01T10:20:00Z',
  };
}

CreateOrderInput _validInput() {
  return CreateOrderInput(
    customerId: 'customer-1',
    currency: 'USD',
    items: <OrderItem>[
      const OrderItem(productId: 'sku-1', quantity: 2, unitPrice: 12.5),
    ],
  );
}

Future<OrdersFailure> _captureFailure(Future<void> Function() action) async {
  try {
    await action();
  } on OrdersFailure catch (failure) {
    return failure;
  }
  throw StateError(
    'Se esperaba un OrdersFailure y la operación terminó sin error.',
  );
}

String _messageOf(OrdersFailure failure) {
  try {
    final dynamic message = (failure as dynamic).message;
    if (message is String && message.trim().isNotEmpty) {
      return message.toLowerCase();
    }
  } on Object {
    // Se usa la representación textual como respaldo.
  }
  return failure.toString().toLowerCase();
}

Object? _causeOf(OrdersFailure failure) {
  try {
    return (failure as dynamic).cause as Object?;
  } on Object {
    return null;
  }
}

void main() {
  group('HttpOrdersGateway', () {
    test('Consulta de pedidos exitosa', () async {
      String? requestedMethod;
      String? requestedPath;

      final gateway = HttpOrdersGateway(
        _FakeApiClient((method, path, body) async {
          requestedMethod = method;
          requestedPath = path;
          return _jsonResponse(
            200,
            <Object?>[
              _orderJson(),
              _orderJson(orderId: 'order-2', customerId: 'customer-2'),
            ],
          );
        }),
      );

      final orders = await gateway.listOrders();

      expect(requestedMethod, 'GET');
      expect(requestedPath, '/orders');
      expect(orders, hasLength(2));
      expect(orders.first.orderId, 'order-1');
      expect(orders.first.customerId, 'customer-1');
      expect(orders.first.status, 'PENDING');
      expect(orders.first.items.single.productId, 'sku-1');
      expect(orders.first.items.single.quantity, 2);
      expect(orders.first.items.single.unitPrice, 12.5);
      expect(orders.first.totalAmount, 25.0);
      expect(orders.first.currency, 'USD');
      expect(orders.first.createdAt.isUtc, isTrue);
      expect(orders.last.orderId, 'order-2');
    });

    test('Creación de pedido exitosa', () async {
      String? requestedMethod;
      String? requestedPath;
      Map<String, Object?>? sentBody;

      final gateway = HttpOrdersGateway(
        _FakeApiClient((method, path, body) async {
          requestedMethod = method;
          requestedPath = path;
          sentBody = body;
          return _jsonResponse(201, _orderJson());
        }),
      );

      final order = await gateway.createOrder(_validInput());

      expect(requestedMethod, 'POST');
      expect(requestedPath, '/orders');

      final body = sentBody!;
      expect(body['customerId'], 'customer-1');
      expect(body['currency'], 'USD');

      final items = body['items'] as List<Object?>;
      expect(items, hasLength(1));
      final item = items.single as Map<String, Object?>;
      expect(item['productId'], 'sku-1');
      expect(item['quantity'], 2);
      expect(item['unitPrice'], 12.5);

      expect(order.orderId, 'order-1');
      expect(order.totalAmount, 25.0);
    });

    test('Credenciales rechazadas se mapean', () async {
      final gateway = HttpOrdersGateway(
        _FakeApiClient((method, path, body) async {
          return _jsonResponse(
            401,
            <String, Object?>{
              'code': 'UNAUTHORIZED',
              'message': 'Token inválido o expirado.',
              'requestId': 'req-401',
            },
          );
        }),
      );

      final failure = await _captureFailure(gateway.listOrders);

      expect(failure, isA<OrdersFailure>());
      expect(_messageOf(failure), contains('autentic'));
      expect(
        failure.toString(),
        isNot(contains('ClientException')),
        reason: 'El fallo no debe filtrar excepciones crudas del transporte.',
      );
    });

    test('Indisponibilidad se mapea', () async {
      final timeoutGateway = HttpOrdersGateway(
        _FakeApiClient((method, path, body) async {
          throw TimeoutException(
            'La API no respondió.',
            const Duration(seconds: 5),
          );
        }),
      );

      final timeoutFailure = await _captureFailure(
        () => timeoutGateway.createOrder(_validInput()),
      );

      expect(timeoutFailure, isA<OrdersFailure>());
      expect(_causeOf(timeoutFailure), isA<TimeoutException>());

      final unavailableGateway = HttpOrdersGateway(
        _FakeApiClient((method, path, body) async {
          return _jsonResponse(
            503,
            <String, Object?>{
              'code': 'SERVICE_UNAVAILABLE',
              'message': 'Intenta nuevamente más tarde.',
              'requestId': 'req-503',
            },
          );
        }),
      );

      final unavailableFailure = await _captureFailure(
        () => unavailableGateway.createOrder(_validInput()),
      );

      expect(unavailableFailure, isA<OrdersFailure>());
      expect(_messageOf(unavailableFailure), contains('no disponible'));
      expect(_causeOf(unavailableFailure), isNotNull);
    });
  });
}