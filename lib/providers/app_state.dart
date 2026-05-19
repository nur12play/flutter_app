import '../models/index.dart';

class AppState {
  final List<FoodItem> cart;
  final List<Order> orders;
  final List<FoodItem> menu;
  final bool menuLoading;
  final List<Message> messages;
  final String? currentUser;

  const AppState({
    this.cart = const [],
    this.orders = const [],
    this.menu = const [],
    this.menuLoading = true,
    this.messages = const [],
    this.currentUser,
  });

  AppState copyWith({
    List<FoodItem>? cart,
    List<Order>? orders,
    List<FoodItem>? menu,
    bool? menuLoading,
    List<Message>? messages,
    String? currentUser,
  }) {
    return AppState(
      cart: cart ?? this.cart,
      orders: orders ?? this.orders,
      menu: menu ?? this.menu,
      menuLoading: menuLoading ?? this.menuLoading,
      messages: messages ?? this.messages,
      currentUser: currentUser ?? this.currentUser,
    );
  }
}
