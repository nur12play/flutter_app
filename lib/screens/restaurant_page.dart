import 'package:flutter/material.dart';
import '../providers/restaurant_provider.dart';
import '../providers/app_state.dart';
import '../widgets/menu_card.dart';

class RestaurantPage extends StatelessWidget {
  const RestaurantPage({super.key});

  int _getGridCount(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    if (w > 1100) return 4;
    if (w > 700) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final notifier = RestaurantProvider.of(context);

    return Scaffold(
      body: StreamBuilder<AppState>(
        stream: notifier.stream,
        initialData: notifier.state,
        builder: (context, snapshot) {
          final state = snapshot.data ?? notifier.state;
          final cart = state.cart;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 260,
                pinned: true,
                title: const Text('My Restaurant'),
                actions: [
                  IconButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/orders'),
                    icon: const Icon(Icons.receipt_long),
                    tooltip: 'Orders',
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pushNamed(
                            context, '/checkout'),
                        icon: const Icon(Icons.shopping_cart),
                        tooltip: 'Cart',
                      ),
                      if (cart.isNotEmpty)
                        Positioned(
                          right: 6,
                          top: 6,
                          child: CircleAvatar(
                            radius: 9,
                            backgroundColor: Colors.red,
                            child: Text(
                              '${cart.length}',
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.white),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.network(
                    'https://images.unsplash.com/photo-1552566626-52f8b828add9?w=1200',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Restaurant Info',
                          style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('Address: 21 Main Street'),
                      const Text('Rating: ⭐ 4.8'),
                      const Text('Cuisine: Fast Food & Healthy Food'),
                      const SizedBox(height: 20),
                      const Text('Menu',
                          style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Row(
                        children: const [
                          Icon(Icons.cloud_done,
                              size: 14, color: Colors.grey),
                          SizedBox(width: 4),
                          Text('Loaded from network',
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (state.menuLoading)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = state.menu[index];
                        final inCart = cart.contains(item);
                        return MenuCard(item: item, inCart: inCart);
                      },
                      childCount: state.menu.length,
                    ),
                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: _getGridCount(context),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.78,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
