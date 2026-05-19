import 'package:flutter/material.dart';
import 'restaurant_state_notifier.dart';

class RestaurantProvider extends InheritedWidget {
  final RestaurantStateNotifier notifier;

  const RestaurantProvider({
    super.key,
    required this.notifier,
    required super.child,
  });

  static RestaurantStateNotifier of(BuildContext context) {
    final provider =
        context.dependOnInheritedWidgetOfExactType<RestaurantProvider>();
    assert(provider != null, 'RestaurantProvider not found in widget tree');
    return provider!.notifier;
  }

  @override
  bool updateShouldNotify(RestaurantProvider oldWidget) =>
      notifier != oldWidget.notifier;
}
