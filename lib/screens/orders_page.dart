import 'package:flutter/material.dart';
import '../providers/restaurant_provider.dart';
import '../providers/app_state.dart';
import '../utils/date_formatter.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notifier = RestaurantProvider.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: StreamBuilder<AppState>(
        stream: notifier.stream,
        initialData: notifier.state,
        builder: (context, snapshot) {
          final orders =
              (snapshot.data ?? notifier.state).orders;

          if (orders.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.receipt_long,
                      size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('No orders yet',
                      style: TextStyle(
                          fontSize: 20, color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order =
                  orders[orders.length - 1 - index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ExpansionTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.orange,
                    child: Text(
                      '${orders.length - index}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  title: Text(order.customerName,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold)),
                  subtitle: Text(
                      '${order.orderType} · \$${order.total.toStringAsFixed(2)} · ${order.items.length} items'),
                  trailing: Text(
                    formatDate(order.createdAt),
                    style: const TextStyle(
                        fontSize: 11, color: Colors.grey),
                  ),
                  children: order.items.map((item) {
                    return ListTile(
                      dense: true,
                      leading:
                          const Icon(Icons.fastfood, size: 18),
                      title: Text(item.name),
                      trailing: Text(
                          '\$${item.price.toStringAsFixed(2)}'),
                    );
                  }).toList(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
