import 'package:flutter/material.dart';
import '../models/index.dart';
import '../providers/restaurant_provider.dart';

class DetailsPage extends StatelessWidget {
  final FoodItem item;
  const DetailsPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final notifier = RestaurantProvider.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: ListView(
            children: [
              Image.network(item.image,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                        height: 300,
                        color: Colors.grey.shade200,
                        child: const Icon(Icons.fastfood,
                            size: 64, color: Colors.grey),
                      )),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name,
                        style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(item.subtitle,
                        style: const TextStyle(
                            fontSize: 20, color: Colors.grey)),
                    const SizedBox(height: 8),
                    Text('\$${item.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                            fontSize: 22)),
                    const SizedBox(height: 20),
                    Text(item.description,
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              notifier.addToCart(item);
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                content: Text(
                                    '${item.name} added to cart!'),
                                duration:
                                    const Duration(seconds: 1),
                                backgroundColor: Colors.orange,
                              ));
                            },
                            icon: const Icon(
                                Icons.add_shopping_cart),
                            label: const Text('Add to Cart'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          onPressed: () =>
                              Navigator.pop(context),
                          child: const Text('Back'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
