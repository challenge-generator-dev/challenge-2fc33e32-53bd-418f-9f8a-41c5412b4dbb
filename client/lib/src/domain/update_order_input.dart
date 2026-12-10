import 'order.dart';

class UpdateOrderInput {
  final String? status;
  final List<OrderItem>? items;

  UpdateOrderInput({
    this.status,
    List<OrderItem>? items,
  }) : items = items == null
            ? null
            : List<OrderItem>.unmodifiable(items);

  bool get hasChanges => status != null || items != null;

  bool get isValid => validate().isEmpty;

  List<String> validate() {
    final errors = <String>[];

    if (!hasChanges) {
      errors.add('Debes indicar status o items para actualizar el pedido.');
    }

    final requestedStatus = status;
    if (requestedStatus != null && requestedStatus.trim().isEmpty) {
      errors.add('status no puede ser una cadena vacía.');
    }

    final requestedItems = items;
    if (requestedItems != null) {
      for (var index = 0; index < requestedItems.length; index++) {
        final itemErrors = requestedItems[index].validate();
        errors.addAll(
          itemErrors.map((error) => 'items[$index]: $error'),
        );
      }
    }

    return errors;
  }

  Map<String, Object?> toJson() {
    final errors = validate();
    if (errors.isNotEmpty) {
      throw FormatException(
        'La entrada de actualización no es válida: ${errors.join(' ')}',
      );
    }

    final body = <String, Object?>{};
    final requestedStatus = status;
    final requestedItems = items;

    if (requestedStatus != null) {
      body['status'] = requestedStatus.trim();
    }
    if (requestedItems != null) {
      body['items'] = requestedItems
          .map((item) => item.toJson())
          .toList(growable: false);
    }

    return body;
  }

  UpdateOrderInput copyWith({
    String? status,
    List<OrderItem>? items,
  }) {
    return UpdateOrderInput(
      status: status ?? this.status,
      items: items ?? this.items,
    );
  }

  @override
  String toString() {
    return 'UpdateOrderInput(status: $status, '
        'items: ${items == null ? null : items!.length})';
  }
}