class OrderItem {
  final String productId;
  final int quantity;
  final double unitPrice;

  const OrderItem({
    required this.productId,
    required this.quantity,
    required this.unitPrice,
  });

  factory OrderItem.fromJson(Map<String, Object?> json) {
    return OrderItem(
      productId: _requiredString(json, 'productId'),
      quantity: _requiredInt(json, 'quantity'),
      unitPrice: _requiredDouble(json, 'unitPrice'),
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'productId': productId,
      'quantity': quantity,
      'unitPrice': unitPrice,
    };
  }

  List<String> validate() {
    final errors = <String>[];

    if (productId.trim().isEmpty) {
      errors.add('productId no puede estar vacío.');
    }
    if (quantity <= 0) {
      errors.add('quantity debe ser mayor que cero.');
    }
    if (!unitPrice.isFinite || unitPrice < 0) {
      errors.add('unitPrice debe ser un importe finito no negativo.');
    }

    return errors;
  }

  OrderItem copyWith({
    String? productId,
    int? quantity,
    double? unitPrice,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is OrderItem &&
            other.productId == productId &&
            other.quantity == quantity &&
            other.unitPrice == unitPrice;
  }

  @override
  int get hashCode => Object.hash(productId, quantity, unitPrice);

  @override
  String toString() {
    return 'OrderItem(productId: $productId, quantity: $quantity, '
        'unitPrice: $unitPrice)';
  }
}

class Order {
  final String orderId;
  final String customerId;
  final String status;
  final List<OrderItem> items;
  final double totalAmount;
  final String currency;
  final DateTime createdAt;
  final DateTime updatedAt;

  Order({
    required this.orderId,
    required this.customerId,
    required this.status,
    required List<OrderItem> items,
    required this.totalAmount,
    required this.currency,
    required DateTime createdAt,
    required DateTime updatedAt,
  })  : items = List<OrderItem>.unmodifiable(items),
        createdAt = createdAt.toUtc(),
        updatedAt = updatedAt.toUtc();

  factory Order.fromJson(Map<String, Object?> json) {
    final rawItems = json['items'];
    if (rawItems is! List) {
      throw const FormatException(
        'El campo "items" debe ser una lista de artículos.',
      );
    }

    final items = <OrderItem>[];
    for (var index = 0; index < rawItems.length; index++) {
      final itemJson = _requiredMap(rawItems[index], 'items[$index]');
      items.add(OrderItem.fromJson(itemJson));
    }

    return Order(
      orderId: _requiredString(json, 'orderId'),
      customerId: _requiredString(json, 'customerId'),
      status: _requiredString(json, 'status'),
      items: items,
      totalAmount: _requiredDouble(json, 'totalAmount'),
      currency: _requiredString(json, 'currency'),
      createdAt: _requiredUtcDate(json, 'createdAt'),
      updatedAt: _requiredUtcDate(json, 'updatedAt'),
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'orderId': orderId,
      'customerId': customerId,
      'status': status,
      'items': items
          .map((item) => item.toJson())
          .toList(growable: false),
      'totalAmount': totalAmount,
      'currency': currency,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  List<String> validate() {
    final errors = <String>[];

    if (orderId.trim().isEmpty) {
      errors.add('orderId no puede estar vacío.');
    }
    if (customerId.trim().isEmpty) {
      errors.add('customerId no puede estar vacío.');
    }
    if (status.trim().isEmpty) {
      errors.add('status no puede estar vacío.');
    }
    if (currency.trim().isEmpty) {
      errors.add('currency no puede estar vacío.');
    }
    if (!totalAmount.isFinite || totalAmount < 0) {
      errors.add('totalAmount debe ser un importe finito no negativo.');
    }

    for (var index = 0; index < items.length; index++) {
      final itemErrors = items[index].validate();
      errors.addAll(
        itemErrors.map((error) => 'items[$index]: $error'),
      );
    }

    return errors;
  }

  Order copyWith({
    String? orderId,
    String? customerId,
    String? status,
    List<OrderItem>? items,
    double? totalAmount,
    String? currency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Order(
      orderId: orderId ?? this.orderId,
      customerId: customerId ?? this.customerId,
      status: status ?? this.status,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      currency: currency ?? this.currency,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Order &&
            other.orderId == orderId &&
            other.customerId == customerId &&
            other.status == status &&
            _sameItems(other.items, items) &&
            other.totalAmount == totalAmount &&
            other.currency == currency &&
            other.createdAt == createdAt &&
            other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      orderId,
      customerId,
      status,
      Object.hashAll(items),
      totalAmount,
      currency,
      createdAt,
      updatedAt,
    );
  }

  @override
  String toString() {
    return 'Order(orderId: $orderId, customerId: $customerId, '
        'status: $status, items: ${items.length}, '
        'totalAmount: $totalAmount, currency: $currency)';
  }
}

String _requiredString(Map<String, Object?> json, String field) {
  final value = json[field];
  if (value is! String || value.trim().isEmpty) {
    throw FormatException('El campo "$field" debe ser un texto no vacío.');
  }
  return value;
}

int _requiredInt(Map<String, Object?> json, String field) {
  final value = json[field];
  if (value is int) {
    return value;
  }
  if (value is num && value.isFinite && value == value.round()) {
    return value.toInt();
  }
  throw FormatException('El campo "$field" debe ser un número entero.');
}

double _requiredDouble(Map<String, Object?> json, String field) {
  final value = json[field];
  if (value is num && value.isFinite) {
    return value.toDouble();
  }
  throw FormatException('El campo "$field" debe ser un número finito.');
}

DateTime _requiredUtcDate(Map<String, Object?> json, String field) {
  final value = json[field];

  if (value is DateTime) {
    return value.toUtc();
  }
  if (value is String) {
    final parsed = DateTime.tryParse(value);
    if (parsed != null) {
      return parsed.toUtc();
    }
  }

  throw FormatException(
    'El campo "$field" debe ser una fecha ISO-8601 válida.',
  );
}

Map<String, Object?> _requiredMap(Object? value, String field) {
  if (value is Map<String, Object?>) {
    return value;
  }
  if (value is Map) {
    try {
      return Map<String, Object?>.from(value);
    } on Object {
      throw FormatException('El campo "$field" contiene claves inválidas.');
    }
  }
  throw FormatException('El campo "$field" debe ser un objeto JSON.');
}

bool _sameItems(List<OrderItem> left, List<OrderItem> right) {
  if (identical(left, right)) {
    return true;
  }
  if (left.length != right.length) {
    return false;
  }

  for (var index = 0; index < left.length; index++) {
    if (left[index] != right[index]) {
      return false;
    }
  }
  return true;
}