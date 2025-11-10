class LineItem {
  String id;
  String productName;
  double quantity;
  double rate;
  double discount;
  double taxPercent;

  LineItem({
    required this.id,
    this.productName = '',
    this.quantity = 1.0,
    this.rate = 0.0,
    this.discount = 0.0,
    this.taxPercent = 0.0,
  });

  /// Calculate item total: ((rate - discount) * quantity) + tax
  double get itemTotal {
    final subtotal = (rate - discount) * quantity;
    final taxAmount = subtotal * (taxPercent / 100);
    return subtotal + taxAmount;
  }

  /// Calculate subtotal before tax
  double get subtotal {
    return (rate - discount) * quantity;
  }

  /// Calculate tax amount
  double get taxAmount {
    return subtotal * (taxPercent / 100);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productName': productName,
      'quantity': quantity,
      'rate': rate,
      'discount': discount,
      'taxPercent': taxPercent,
    };
  }

  factory LineItem.fromJson(Map<String, dynamic> json) {
    return LineItem(
      id: json['id'],
      productName: json['productName'] ?? '',
      quantity: (json['quantity'] ?? 1.0).toDouble(),
      rate: (json['rate'] ?? 0.0).toDouble(),
      discount: (json['discount'] ?? 0.0).toDouble(),
      taxPercent: (json['taxPercent'] ?? 0.0).toDouble(),
    );
  }

  LineItem copyWith({
    String? id,
    String? productName,
    double? quantity,
    double? rate,
    double? discount,
    double? taxPercent,
  }) {
    return LineItem(
      id: id ?? this.id,
      productName: productName ?? this.productName,
      quantity: quantity ?? this.quantity,
      rate: rate ?? this.rate,
      discount: discount ?? this.discount,
      taxPercent: taxPercent ?? this.taxPercent,
    );
  }
}
