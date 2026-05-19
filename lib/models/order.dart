import 'food_item.dart';

class Order {
  final String customerName;
  final String orderType;
  final List<FoodItem> items;
  final double total;
  final DateTime createdAt;

  Order({
    required this.customerName,
    required this.orderType,
    required this.items,
    required this.total,
    required this.createdAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      customerName: json['customerName'] as String,
      orderType: json['orderType'] as String,
      items: (json['items'] as List)
          .map((e) => FoodItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'customerName': customerName,
        'orderType': orderType,
        'items': items.map((e) => e.toJson()).toList(),
        'total': total,
        'createdAt': createdAt.toIso8601String(),
      };

  String get displayText =>
      '$customerName · $orderType · ${items.length} items · \$${total.toStringAsFixed(2)}';
}
