import 'client_info.dart';
import 'line_item.dart';
import 'quote_status.dart';

class Quote {
  String id;
  ClientInfo clientInfo;
  List<LineItem> lineItems;
  QuoteStatus status;
  DateTime createdAt;
  DateTime updatedAt;
  bool isTaxInclusive;

  Quote({
    required this.id,
    required this.clientInfo,
    required this.lineItems,
    this.status = QuoteStatus.draft,
    required this.createdAt,
    required this.updatedAt,
    this.isTaxInclusive = false,
  });

  /// Calculate quote subtotal (sum of all item subtotals)
  double get subtotal {
    return lineItems.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  /// Calculate total tax amount
  double get totalTax {
    return lineItems.fold(0.0, (sum, item) => sum + item.taxAmount);
  }

  /// Calculate grand total
  double get grandTotal {
    if (isTaxInclusive) {
      // If tax inclusive, grand total = subtotal (tax is already included in rates)
      return lineItems.fold(
        0.0,
        (sum, item) => sum + (item.rate * item.quantity),
      );
    } else {
      // If tax exclusive, grand total = subtotal + tax
      return lineItems.fold(0.0, (sum, item) => sum + item.itemTotal);
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientInfo': clientInfo.toJson(),
      'lineItems': lineItems.map((item) => item.toJson()).toList(),
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isTaxInclusive': isTaxInclusive,
    };
  }

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      id: json['id'],
      clientInfo: ClientInfo.fromJson(json['clientInfo']),
      lineItems: (json['lineItems'] as List)
          .map((item) => LineItem.fromJson(item))
          .toList(),
      status: QuoteStatus.fromString(json['status']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      isTaxInclusive: json['isTaxInclusive'] ?? false,
    );
  }

  Quote copyWith({
    String? id,
    ClientInfo? clientInfo,
    List<LineItem>? lineItems,
    QuoteStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isTaxInclusive,
  }) {
    return Quote(
      id: id ?? this.id,
      clientInfo: clientInfo ?? this.clientInfo,
      lineItems: lineItems ?? this.lineItems,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isTaxInclusive: isTaxInclusive ?? this.isTaxInclusive,
    );
  }
}
