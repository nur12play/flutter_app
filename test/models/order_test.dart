import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/models/order.dart';
import 'package:flutter_application_1/models/food_item.dart';

void main() {
  group('Order', () {
    test('fromJson creates Order correctly', () {
      final json = {
        'customerName': 'John',
        'orderType': 'Delivery',
        'items': [
          {
            'name': 'Burger',
            'subtitle': 'Beef',
            'image': 'img',
            'description': 'desc',
            'price': 5.99,
          }
        ],
        'total': 5.99,
        'createdAt': '2024-01-01T10:00:00.000Z',
      };

      final order = Order.fromJson(json);

      expect(order.customerName, 'John');
      expect(order.orderType, 'Delivery');
      expect(order.items.length, 1);
      expect(order.total, 5.99);
    });

    test('toJson serializes Order correctly', () {
      final items = [
        FoodItem(
          name: 'Burger',
          subtitle: 'Beef',
          image: 'img',
          description: 'desc',
          price: 5.99,
        )
      ];
      final order = Order(
        customerName: 'John',
        orderType: 'Delivery',
        items: items,
        total: 5.99,
        createdAt: DateTime(2024, 1, 1),
      );

      final json = order.toJson();

      expect(json['customerName'], 'John');
      expect(json['orderType'], 'Delivery');
      expect(json['items'].length, 1);
      expect(json['total'], 5.99);
    });

    test('displayText formats correctly', () {
      final items = [
        FoodItem(
          name: 'Burger',
          subtitle: 'Beef',
          image: 'img',
          description: 'desc',
          price: 5.99,
        ),
        FoodItem(
          name: 'Pizza',
          subtitle: 'Pepperoni',
          image: 'img',
          description: 'desc',
          price: 7.99,
        )
      ];
      final order = Order(
        customerName: 'John',
        orderType: 'Delivery',
        items: items,
        total: 13.98,
        createdAt: DateTime(2024, 1, 1),
      );

      expect(order.displayText, contains('John'));
      expect(order.displayText, contains('Delivery'));
      expect(order.displayText, contains('2 items'));
      expect(order.displayText, contains('13.98'));
    });
  });
}
