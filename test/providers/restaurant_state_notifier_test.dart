import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_application_1/providers/restaurant_state_notifier.dart';
import 'package:flutter_application_1/models/food_item.dart';
import 'package:flutter_application_1/models/order.dart';

void main() {
  group('RestaurantStateNotifier', () {
    late RestaurantStateNotifier notifier;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      notifier = RestaurantStateNotifier(prefs);
      await Future.delayed(const Duration(milliseconds: 100));
    });

    tearDown(() {
      notifier.dispose();
    });

    test('initial state has empty cart', () {
      expect(notifier.state.cart, isEmpty);
    });

    test('addToCart adds item to cart', () {
      final item = FoodItem(
        name: 'Burger',
        subtitle: 'Beef',
        image: 'img',
        description: 'desc',
        price: 5.99,
      );

      notifier.addToCart(item);

      expect(notifier.state.cart.length, 1);
      expect(notifier.state.cart[0].name, 'Burger');
    });

    test('addToCart multiple items increases cart length', () {
      final item1 = FoodItem(
        name: 'Burger',
        subtitle: 'Beef',
        image: 'img',
        description: 'desc',
        price: 5.99,
      );
      final item2 = FoodItem(
        name: 'Pizza',
        subtitle: 'Pepperoni',
        image: 'img',
        description: 'desc',
        price: 7.99,
      );

      notifier.addToCart(item1);
      notifier.addToCart(item2);

      expect(notifier.state.cart.length, 2);
    });

    test('removeFromCart removes item by index', () {
      final item = FoodItem(
        name: 'Burger',
        subtitle: 'Beef',
        image: 'img',
        description: 'desc',
        price: 5.99,
      );

      notifier.addToCart(item);
      notifier.removeFromCart(0);

      expect(notifier.state.cart.length, 0);
    });

    test('clearCart empties the cart', () {
      final item = FoodItem(
        name: 'Burger',
        subtitle: 'Beef',
        image: 'img',
        description: 'desc',
        price: 5.99,
      );

      notifier.addToCart(item);
      notifier.addToCart(item);
      notifier.clearCart();

      expect(notifier.state.cart.length, 0);
    });

    test('submitOrder adds order and clears cart', () async {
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
        createdAt: DateTime.now(),
      );

      notifier.addToCart(items[0]);
      notifier.submitOrder(order);

      await Future.delayed(const Duration(milliseconds: 100));
      expect(notifier.state.orders.length, 1);
      expect(notifier.state.cart.length, 0);
    });

    test('setCurrentUser updates current user', () {
      notifier.setCurrentUser('Alice');

      expect(notifier.state.currentUser, 'Alice');
    });

    test('sendMessage adds message when user is set', () async {
      notifier.setCurrentUser('Alice');
      await notifier.sendMessage('Hello!');

      await Future.delayed(const Duration(milliseconds: 200));
      expect(notifier.state.messages.length, 1);
      expect(notifier.state.messages[0].sender, 'Alice');
      expect(notifier.state.messages[0].text, 'Hello!');
    });

    test('stream emits state changes', () async {
      final item = FoodItem(
        name: 'Burger',
        subtitle: 'Beef',
        image: 'img',
        description: 'desc',
        price: 5.99,
      );

      expect(notifier.stream, emits(isA<dynamic>()));

      notifier.addToCart(item);
    });
  });
}
