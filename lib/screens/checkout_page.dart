import 'package:flutter/material.dart';
import '../models/index.dart';
import '../providers/restaurant_provider.dart';
import '../providers/restaurant_state_notifier.dart';
import '../providers/app_state.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController _nameController =
      TextEditingController();
  String _orderType = 'Delivery';

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  double _getTotal(List<FoodItem> cart) =>
      cart.fold(0.0, (sum, item) => sum + item.price);

  void _submitOrder(RestaurantStateNotifier notifier,
      List<FoodItem> cart) {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please enter your name'),
            backgroundColor: Colors.red),
      );
      return;
    }
    if (cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Your cart is empty'),
            backgroundColor: Colors.red),
      );
      return;
    }

    final order = Order(
      customerName: _nameController.text.trim(),
      orderType: _orderType,
      items: List<FoodItem>.from(cart),
      total: _getTotal(cart),
      createdAt: DateTime.now(),
    );

    notifier.submitOrder(order);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Order placed! 🎉'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final notifier = RestaurantProvider.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: StreamBuilder<AppState>(
        stream: notifier.stream,
        initialData: notifier.state,
        builder: (context, snapshot) {
          final state = snapshot.data ?? notifier.state;
          final cart = state.cart;
          final total = _getTotal(cart);

          return Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                const Text('Your Order',
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),

                if (cart.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Text('Cart is empty',
                          style: TextStyle(
                              fontSize: 18, color: Colors.grey)),
                    ),
                  )
                else
                  ...List.generate(cart.length, (index) {
                    final item = cart[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(item.image,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.fastfood)),
                        ),
                        title: Text(item.name),
                        subtitle: Text(
                            '\$${item.price.toStringAsFixed(2)}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.remove_circle,
                              color: Colors.red),
                          onPressed: () =>
                              notifier.removeFromCart(index),
                          tooltip: 'Remove',
                        ),
                      ),
                    );
                  }),

                const Divider(height: 32),
                Text('Total: \$${total.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),

                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Your Name',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  initialValue: _orderType,
                  items: ['Delivery', 'Pick-Up'].map((value) {
                    return DropdownMenuItem(
                        value: value, child: Text(value));
                  }).toList(),
                  onChanged: (value) =>
                      setState(() => _orderType = value!),
                  decoration: const InputDecoration(
                    labelText: 'Order Type',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.delivery_dining),
                  ),
                ),
                const SizedBox(height: 30),

                ElevatedButton.icon(
                  onPressed: cart.isEmpty
                      ? null
                      : () => _submitOrder(notifier, cart),
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Submit Order'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.shade300,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: cart.isEmpty
                      ? null
                      : () => notifier.clearCart(),
                  icon: const Icon(Icons.delete_outline,
                      color: Colors.red),
                  label: const Text('Clear Cart',
                      style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
