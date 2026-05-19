import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:flutter_application_1/services/menu_service.dart';

class MockHttpClient extends Mock implements http.Client {}

void main() {
  group('MenuService', () {
    late MenuService menuService;

    setUp(() {
      menuService = MenuService();
    });

    test('fetchMenu returns local menu on network error', () async {
      final menu = await menuService.fetchMenu();

      expect(menu.isNotEmpty, true);
      expect(menu[0].name, 'Burger');
    });

    test('local menu has correct items', () async {
      final menu = await menuService.fetchMenu();

      expect(menu.length, greaterThanOrEqualTo(6));
      expect(menu.where((item) => item.name == 'Burger').isNotEmpty, true);
      expect(menu.where((item) => item.name == 'Pizza').isNotEmpty, true);
    });

    test('all menu items have required fields', () async {
      final menu = await menuService.fetchMenu();

      for (final item in menu) {
        expect(item.name.isNotEmpty, true);
        expect(item.subtitle.isNotEmpty, true);
        expect(item.image.isNotEmpty, true);
        expect(item.description.isNotEmpty, true);
        expect(item.price, greaterThan(0));
      }
    });

    test('menu items have correct prices', () async {
      final menu = await menuService.fetchMenu();

      final burger = menu.firstWhere((item) => item.name == 'Burger');
      expect(burger.price, 5.99);

      final pizza = menu.firstWhere((item) => item.name == 'Pizza');
      expect(pizza.price, 7.49);
    });
  });
}
