import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/index.dart';
import '../services/menu_service.dart';
import '../services/firebase_service.dart';
import 'app_state.dart';

class RestaurantStateNotifier {
  final SharedPreferences _prefs;
  final MenuService _menuService = MenuService();
  final FirebaseService _firebaseService = FirebaseService();

  AppState _state = const AppState();

  final StreamController<AppState> _streamController =
      StreamController<AppState>.broadcast();

  late final Stream<AppState> stream = _streamController.stream;

  late final StreamSubscription<List<Message>>? _messagesSubscription;

  RestaurantStateNotifier(this._prefs) {
    _loadOrdersFromPrefs();
    _loadMenu();
    _initFirebase();
  }

  AppState get state => _state;

  void _emit(AppState newState) {
    _state = newState;
    _streamController.sink.add(_state);
  }

  Future<void> _initFirebase() async {
    await _firebaseService.initializeFirebase();
    _messagesSubscription = _firebaseService.getMessagesStream().listen((messages) {
      _emit(_state.copyWith(messages: messages));
    });
  }

  Future<void> _loadMenu() async {
    _emit(_state.copyWith(menuLoading: true));
    final menu = await _menuService.fetchMenu();
    _emit(_state.copyWith(menu: menu, menuLoading: false));
  }

  void addToCart(FoodItem item) {
    _emit(_state.copyWith(cart: [..._state.cart, item]));
  }

  void removeFromCart(int index) {
    final updated = List<FoodItem>.from(_state.cart)..removeAt(index);
    _emit(_state.copyWith(cart: updated));
  }

  void clearCart() {
    _emit(_state.copyWith(cart: []));
  }

  void submitOrder(Order order) {
    final updated = [..._state.orders, order];
    _emit(_state.copyWith(orders: updated, cart: []));
    _saveOrdersToPrefs(updated);
  }

  Future<void> _saveOrdersToPrefs(List<Order> orders) async {
    final encoded =
        jsonEncode(orders.map((o) => o.toJson()).toList());
    await _prefs.setString('orders', encoded);
  }

  void _loadOrdersFromPrefs() {
    final raw = _prefs.getString('orders');
    if (raw != null) {
      try {
        final List<dynamic> list = jsonDecode(raw) as List<dynamic>;
        final orders = list
            .map((e) => Order.fromJson(e as Map<String, dynamic>))
            .toList();
        _emit(_state.copyWith(orders: orders));
      } catch (_) {
        // corrupt data — ignore
      }
    }
  }

  Future<void> sendMessage(String text) async {
    if (_state.currentUser == null || text.isEmpty) return;
    await _firebaseService.sendMessage(_state.currentUser!, text);
  }

  void setCurrentUser(String username) {
    _emit(_state.copyWith(currentUser: username));
    _prefs.setString('currentUser', username);
  }

  void loadCurrentUser() {
    final username = _prefs.getString('currentUser');
    if (username != null) {
      _emit(_state.copyWith(currentUser: username));
    }
  }

  void dispose() {
    _messagesSubscription?.cancel();
    _firebaseService.dispose();
    _streamController.close();
  }
}
