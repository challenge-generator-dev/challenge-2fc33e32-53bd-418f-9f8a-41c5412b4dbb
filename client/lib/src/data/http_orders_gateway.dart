// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' show ClientException;

import '../domain/api_error.dart';
import '../domain/create_order_input.dart';
import '../domain/delete_order_result.dart';
import '../domain/order.dart';
import '../domain/orders_failure.dart';
import '../domain/orders_gateway.dart';
import '../domain/update_order_input.dart';
import 'api_client.dart';

/// Adaptador saliente que implementa [OrdersGateway] sobre la API HTTP.
///
/// Toda la traducción entre HTTP y el dominio ocurre aquí: los widgets y el
/// controlador solo observan [OrdersFailure], nunca excepciones del transporte.
class HttpOrdersGateway implements OrdersGateway {
  HttpOrdersGateway(this._apiClient);

  final ApiClient _apiClient;

  static const String _ordersPath = '/orders';

  @override
  Future<List<Order>> listOrders() async {
    throw UnimplementedError('TODO(reto): listOrders');
  }

  @override
  Future<Order> createOrder(CreateOrderInput input) async {
    throw UnimplementedError('TODO(reto): createOrder');
  }

  @override
  Future<Order> getOrder(String orderId) async {
    throw UnimplementedError('TODO(reto): getOrder');
  }

  @override
  Future<Order> updateOrder(String orderId, UpdateOrderInput input) async {
    throw UnimplementedError('TODO(reto): updateOrder');
  }

  @override
  Future<DeleteOrderResult> deleteOrder(String orderId) async {
    throw UnimplementedError('TODO(reto): deleteOrder');
  }

  Future<ApiResponse> _send(Future<ApiResponse> Function() request) async {
    throw UnimplementedError('TODO(reto): _send');
  }

  String _orderPath(String orderId) {
    throw UnimplementedError('TODO(reto): _orderPath');
  }

  void _ensureValid(List<String> errors, String context) {
    throw UnimplementedError('TODO(reto): _ensureValid');
  }

  void _throwIfFailed(
    ApiResponse response, {
    Set<int> acceptedStatusCodes = const <int>{200},
  }) {
    throw UnimplementedError('TODO(reto): anonymous');
  }

  ApiError? _tryReadApiError(String body) {
    throw UnimplementedError('TODO(reto): _tryReadApiError');
  }

  Object? _decodeBody(String body) {
    throw UnimplementedError('TODO(reto): _decodeBody');
  }

  List<Order> _parseOrderList(Object? payload) {
    throw UnimplementedError('TODO(reto): _parseOrderList');
  }

  Order _parseOrder(Object? payload) {
    throw UnimplementedError('TODO(reto): _parseOrder');
  }

  Map<String, Object?> _asMap(Object? value) {
    throw UnimplementedError('TODO(reto): _asMap');
  }

  Never _invalidResponse(String message, [Object? cause]) {
    throw UnimplementedError('TODO(reto): _invalidResponse');
  }
}