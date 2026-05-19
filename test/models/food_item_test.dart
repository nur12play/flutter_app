import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/models/food_item.dart';

void main() {
  group('FoodItem', () {
    test('fromJson creates FoodItem correctly', () {
      final json = {
        'name': 'Burger',
        'subtitle': 'Juicy beef',
        'image': 'https://example.com/burger.jpg',
        'description': 'A delicious burger',
        'price': 5.99,
      };

      final item = FoodItem.fromJson(json);

      expect(item.name, 'Burger');
      expect(item.subtitle, 'Juicy beef');
      expect(item.price, 5.99);
    });

    test('toJson serializes FoodItem correctly', () {
      final item = FoodItem(
        name: 'Pizza',
        subtitle: 'Pepperoni',
        image: 'https://example.com/pizza.jpg',
        description: 'Cheesy pizza',
        price: 7.99,
      );

      final json = item.toJson();

      expect(json['name'], 'Pizza');
      expect(json['price'], 7.99);
    });

    test('FoodItem equality works correctly', () {
      final item1 = FoodItem(
        name: 'Burger',
        subtitle: 'Beef',
        image: 'img',
        description: 'desc',
        price: 5.99,
      );
      final item2 = FoodItem(
        name: 'Burger',
        subtitle: 'Beef',
        image: 'img',
        description: 'desc',
        price: 5.99,
      );

      expect(item1 == item2, true);
    });

    test('FoodItem with different price are not equal', () {
      final item1 = FoodItem(
        name: 'Burger',
        subtitle: 'Beef',
        image: 'img',
        description: 'desc',
        price: 5.99,
      );
      final item2 = FoodItem(
        name: 'Burger',
        subtitle: 'Beef',
        image: 'img',
        description: 'desc',
        price: 6.99,
      );

      expect(item1 == item2, false);
    });
  });
}
