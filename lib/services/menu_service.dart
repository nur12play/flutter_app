import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/index.dart';

class MenuService {
  static const String _remoteUrl =
      'https://api.npoint.io/2d2c4a20019bfb07d6b5';

  Future<List<FoodItem>> fetchMenu() async {
    try {
      final response = await http
          .get(Uri.parse(_remoteUrl))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
        return data
            .map((e) => FoodItem.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        return _localMenu();
      }
    } catch (_) {
      return _localMenu();
    }
  }

  List<FoodItem> _localMenu() => [
        FoodItem(
          name: 'Burger',
          subtitle: 'Juicy beef burger',
          image:
              'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800',
          description: 'Burger with beef, cheese and vegetables.',
          price: 5.99,
        ),
        FoodItem(
          name: 'Pizza',
          subtitle: 'Pepperoni pizza',
          image:
              'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800',
          description: 'Hot pizza with cheese and pepperoni.',
          price: 7.49,
        ),
        FoodItem(
          name: 'Pasta',
          subtitle: 'Creamy pasta',
          image:
              'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=800',
          description: 'Soft creamy pasta with cheese.',
          price: 6.25,
        ),
        FoodItem(
          name: 'Salad',
          subtitle: 'Fresh salad',
          image:
              'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=800',
          description: 'Healthy vegetable salad.',
          price: 4.50,
        ),
        FoodItem(
          name: 'Cake',
          subtitle: 'Chocolate cake',
          image:
              'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=800',
          description: 'Sweet chocolate dessert.',
          price: 3.99,
        ),
        FoodItem(
          name: 'Orange Juice',
          subtitle: 'Cold drink',
          image:
              'https://images.unsplash.com/photo-1600271886742-f049cd451bba?w=800',
          description: 'Fresh orange juice.',
          price: 2.75,
        ),
      ];
}
