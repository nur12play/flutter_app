import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class FoodItem {
  String name;
  String subtitle;
  String image;
  String description;
  double price;

  FoodItem({
    required this.name,
    required this.subtitle,
    required this.image,
    required this.description,
    required this.price,
  });
}

List<FoodItem> menuItems = [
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

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(
          builder: (context) => RestaurantPage(),
         );
        }

        if (settings.name == '/orders') {
          final orders = settings.arguments as List<String>;
            return MaterialPageRoute(
          builder: (context) => OrdersPage(orders: orders),
          );
        }

        if (settings.name == '/checkout') {
          final cart = settings.arguments as List<FoodItem>;
            return MaterialPageRoute(
            builder: (context) => CheckoutPage(cart: cart),
          );
        }

        if (settings.name == '/details') {
          final item = settings.arguments as FoodItem;
            return MaterialPageRoute(
            builder: (context) => DetailsPage(
            item: item,
            ),
          );
        }

        return MaterialPageRoute(
          builder: (context) => RestaurantPage(),
        );
      },
    );
  }
}

class RestaurantPage extends StatefulWidget {
  @override
  State<RestaurantPage> createState() => _RestaurantPageState();
}

class _RestaurantPageState extends State<RestaurantPage> {
  List<FoodItem> cart = [];
  List<String> orders = [];

  void openCheckout() async {
  if (cart.isEmpty) return;

  final result = await Navigator.pushNamed(
    context,
    '/checkout',
    arguments: cart,
  );

  if (result != null) {
    setState(() {
      orders.add(result as String);
      cart.clear();
    });
  }
}

  void openOrdersPage() {
  Navigator.pushNamed(
    context,
    '/orders',
    arguments: orders,
  );
}

  int getGridCount(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width > 1100) return 4;
    if (width > 700) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            title: Text('My Restaurant'),
            actions: [
              IconButton(
                onPressed: openOrdersPage,
                icon: Icon(Icons.receipt_long),
              ),
              Stack(
                children: [
                  IconButton(
                    onPressed: openCheckout,
                    icon: Icon(Icons.shopping_cart),
                  ),
                  if (cart.isNotEmpty)
                    Positioned(
                      right: 8,
                      top: 6,
                      child: CircleAvatar(
                        radius: 9,
                        backgroundColor: Colors.red,
                        child: Text(
                          '${cart.length}',
                          style: TextStyle(fontSize: 11, color: Colors.white),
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
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Restaurant Info',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text('Address: 21 Main Street'),
                  Text('Rating: 4.8'),
                  Text('Cuisine: Fast Food & Healthy Food'),
                  SizedBox(height: 20),
                  Text(
                    'Menu',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: EdgeInsets.all(16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = menuItems[index];
                  return InkWell(
                    onTap: () {
                     Navigator.pushNamed(
                      context,
                      '/details',
                      arguments: item,
                     ).then((value) {
                     setState(() {});
                     });
                    },
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Image.network(
                              item.image,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(item.subtitle),
                                SizedBox(height: 4),
                                Text('\$${item.price.toStringAsFixed(2)}'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                childCount: menuItems.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: getGridCount(context),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailsPage extends StatelessWidget {
  final FoodItem item;

  DetailsPage({required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
      ),
      body: Center(
        child: Container(
          width: 900,
          child: ListView(
            children: [
              Image.network(
                item.image,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      item.subtitle,
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '\$${item.price.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      item.description,
                      style: TextStyle(fontSize: 18),
                    ),
                    SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Back'),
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

class CheckoutPage extends StatefulWidget {
  final List<FoodItem> cart;

  CheckoutPage({required this.cart});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  TextEditingController nameController = TextEditingController();
  String orderType = 'Delivery';

  double get total {
    double sum = 0;
    for (var item in widget.cart) {
      sum += item.price;
    }
    return sum;
  }

  void submitOrder() {
    if (nameController.text.isEmpty) return;

    String orderText =
        '${nameController.text} - $orderType - ${widget.cart.length} items - \$${total.toStringAsFixed(2)}';

    Navigator.pop(context, orderText);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Checkout'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              'Your Order',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),

            ...widget.cart.map((item) {
              return ListTile(
                leading: Icon(Icons.fastfood),
                title: Text(item.name),
                subtitle: Text('\$${item.price.toStringAsFixed(2)}'),
              );
            }).toList(),

            Divider(),
            SizedBox(height: 10),
            Text('Total: \$${total.toStringAsFixed(2)}'),
            SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Your Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: orderType,
              items: ['Delivery', 'Pick-Up'].map((value) {
                return DropdownMenuItem(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  orderType = value!;
                });
              },
              decoration: InputDecoration(
                labelText: 'Order Type',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 30),

            ElevatedButton(
              onPressed: submitOrder,
              child: Text('Submit Order'),
            ),
          ],
        ),
      ),
    );
  }
}

class OrdersPage extends StatelessWidget {
  final List<String> orders;

  OrdersPage({required this.orders});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Orders'),
      ),
      body: orders.isEmpty
          ? Center(
              child: Text(
                'No orders yet',
                style: TextStyle(fontSize: 20),
              ),
            )
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    leading: Icon(Icons.receipt),
                    title: Text('Order ${index + 1}'),
                    subtitle: Text(orders[index]),
                  ),
                );
              },
            ),
    );
  }
}