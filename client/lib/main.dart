import 'package:flutter/material.dart';

import 'src/config/api_config.dart';
import 'src/data/api_client.dart';
import 'src/data/http_orders_gateway.dart';
import 'src/domain/order.dart';
import 'src/domain/orders_failure.dart';
import 'src/domain/orders_gateway.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // La URL base llega por --dart-define=API_BASE_URL (salida api_endpoint de Terraform).
  final config = ApiConfig.fromEnvironment();
  final apiClient = ApiClient(config: config);
  final OrdersGateway gateway = HttpOrdersGateway(apiClient);

  runApp(OrdersApp(gateway: gateway));
}

class OrdersApp extends StatelessWidget {
  const OrdersApp({super.key, required this.gateway});

  final OrdersGateway gateway;

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF1565C0);

    return MaterialApp(
      title: 'Gestión de pedidos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
      ),
      home: OrdersHomePage(gateway: gateway),
    );
  }
}

class OrdersHomePage extends StatefulWidget {
  const OrdersHomePage({super.key, required this.gateway});

  final OrdersGateway gateway;

  @override
  State<OrdersHomePage> createState() => _OrdersHomePageState();
}

class _OrdersHomePageState extends State<OrdersHomePage> {
  late Future<List<Order>> _ordersFuture;

  @override
  void initState() {
    super.initState();
    _ordersFuture = widget.gateway.listOrders();
  }

  void _reload() {
    setState(() {
      _ordersFuture = widget.gateway.listOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedidos'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: FutureBuilder<List<Order>>(
          future: _ordersFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }

            final error = snapshot.error;
            if (error != null) {
              final message = error is OrdersFailure
                  ? error.message
                  : 'No se pudieron cargar los pedidos.';
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.error_outline,
                          size: 56, color: colorScheme.error),
                      const SizedBox(height: 16),
                      Text(
                        message,
                        style: textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _reload,
                        child: const Text('Reintentar'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final orders = snapshot.data ?? const <Order>[];
            if (orders.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      size: 72,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'No hay pedidos registrados.',
                      style: textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.receipt_long,
                        color: colorScheme.primary),
                    title: Text('Pedido ${order.orderId}'),
                    subtitle: Text('Estado: ${order.status}'),
                    trailing: Text(
                      '${order.totalAmount.toStringAsFixed(2)} ${order.currency}',
                      style: textTheme.titleSmall,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}