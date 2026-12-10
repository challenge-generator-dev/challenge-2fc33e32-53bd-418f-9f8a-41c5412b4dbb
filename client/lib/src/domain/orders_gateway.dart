import 'create_order_input.dart';
import 'delete_order_result.dart';
import 'order.dart';
import 'update_order_input.dart';

abstract interface class OrdersGateway {
  Future<List<Order>> listOrders();

  Future<Order> createOrder(CreateOrderInput input);

  Future<Order> getOrder(String orderId);

  Future<Order> updateOrder(String orderId, UpdateOrderInput input);

  Future<DeleteOrderResult> deleteOrder(String orderId);
}