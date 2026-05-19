import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/index.dart';
import 'providers/restaurant_state_notifier.dart';
import 'providers/restaurant_provider.dart';
import 'screens/restaurant_page.dart';
import 'screens/details_page.dart';
import 'screens/checkout_page.dart';
import 'screens/orders_page.dart';
import 'screens/chat_page.dart';
import 'screens/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatefulWidget {
  final SharedPreferences prefs;
  const MyApp({super.key, required this.prefs});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final RestaurantStateNotifier _notifier;

  @override
  void initState() {
    super.initState();
    _notifier = RestaurantStateNotifier(widget.prefs);
    _notifier.loadCurrentUser();
  }

  @override
  void dispose() {
    _notifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RestaurantProvider(
      notifier: _notifier,
      child: MaterialApp(
        title: 'Flutter App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
          useMaterial3: true,
        ),
        home: _buildHome(),
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(
                  builder: (_) => _buildHome());
            case '/details':
              final item = settings.arguments as FoodItem;
              return MaterialPageRoute(
                  builder: (_) => DetailsPage(item: item));
            case '/checkout':
              return MaterialPageRoute(
                  builder: (_) => const CheckoutPage());
            case '/orders':
              return MaterialPageRoute(
                  builder: (_) => const OrdersPage());
            default:
              return MaterialPageRoute(
                  builder: (_) => _buildHome());
          }
        },
      ),
    );
  }

  Widget _buildHome() {
    return StreamBuilder<String?>(
      stream: _notifier.stream.map((state) => state.currentUser),
      initialData: _notifier.state.currentUser,
      builder: (context, snapshot) {
        final currentUser = snapshot.data;
        if (currentUser == null) {
          return const LoginPage();
        }
        return const HomePage();
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = const [
      RestaurantPage(),
      OrdersPage(),
      ChatPage(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chat',
          ),
        ],
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}
