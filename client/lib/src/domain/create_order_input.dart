import 'order.dart';

class CreateOrderInput {
  final String customerId;
  final List<OrderItem> items;
  final String currency;

  CreateOrderInput({
    required this.customerId,
    required List<OrderItem> items,
    required this.currency,
  }) : items = List<OrderItem>.unmodifiable(items);

  bool get isValid => validate().isEmpty;

  List<String> validate() {
    final errors = <String>[];
    final normalizedCurrency = currency.trim();

    if (customerId.trim().isEmpty) {
      errors.add('customerId es obligatorio.');
    }
    if (items.isEmpty) {
      errors.add('El pedido debe contener al menos un artículo.');
    }
    if (!RegExp(r'^[A-Za-z]{3}$').hasMatch(normalizedCurrency)) {
      errors.add('currency debe ser un código ISO de tres letras.');
    }

    for (var index = 0; index < items.length; index++) {
      final itemErrors = items[index].validate();
      errors.addAll(
        itemErrors.map((error) => 'items[$index]: $error'),
      );
    }

    return errors;
  }

  Map<String, Object?> toJson() {
    final errors = validate();
    if (errors.isNotEmpty) {
      throw FormatException(
        'La entrada de creación no es válida: ${errors.join(' ')}',
      );
    }

    return <String, Object?>{
      'customerId': customerId.trim(),
      'items': items
          .map((item) => item.toJson())
          .toList(growable: false),
      'currency': currency.trim().toUpperCase(),
    };
  }

  CreateOrderInput copyWith({
    String? customerId,
    List<OrderItem>? items,
    String? currency,
  }) {
    return CreateOrderInput(
      customerId: customerId ?? this.customerId,
      items: items ?? this.items,
      currency: currency ?? this.currency,
    );
  }

  @override
  String toString() {
    return 'CreateOrderInput(customerId: $customerId, '
        'items: ${items.length}, currency: $currency)';
  }
}