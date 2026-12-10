class DeleteOrderResult {
  final String orderId;
  final bool deleted;

  const DeleteOrderResult({
    required this.orderId,
    required this.deleted,
  });

  factory DeleteOrderResult.fromJson(Map<String, Object?> json) {
    final rawOrderId = json['orderId'];
    final rawDeleted = json['deleted'];

    if (rawOrderId is! String || rawOrderId.trim().isEmpty) {
      throw const FormatException(
        'La respuesta de eliminación no contiene un orderId válido.',
      );
    }
    if (rawDeleted is! bool) {
      throw const FormatException(
        'La respuesta de eliminación no contiene un indicador deleted válido.',
      );
    }

    return DeleteOrderResult(
      orderId: rawOrderId,
      deleted: rawDeleted,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'orderId': orderId,
      'deleted': deleted,
    };
  }

  DeleteOrderResult copyWith({
    String? orderId,
    bool? deleted,
  }) {
    return DeleteOrderResult(
      orderId: orderId ?? this.orderId,
      deleted: deleted ?? this.deleted,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is DeleteOrderResult &&
            other.orderId == orderId &&
            other.deleted == deleted;
  }

  @override
  int get hashCode => Object.hash(orderId, deleted);

  @override
  String toString() {
    return 'DeleteOrderResult(orderId: $orderId, deleted: $deleted)';
  }
}