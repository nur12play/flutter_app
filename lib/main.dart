import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class Recipe {
  final String title;
  final String subtitle;
  final String imageUrl;
  final String description;
  final String category;

  const Recipe({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.description,
    required this.category,
  });
}

class Category {
  final String name;
  final IconData icon;

  const Category(this.name, this.icon);
}

const categories = [
  Category('All', Icons.apps),
  Category('Fast Food', Icons.fastfood),
  Category('Healthy', Icons.eco),
  Category('Dessert', Icons.cake),
  Category('Drinks', Icons.local_drink),
  Category('Salads', Icons.restaurant),
];

const recipes = [
  Recipe(
    title: 'Burger',
    subtitle: 'Juicy beef burger',
    imageUrl:
        'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800',
    description:
        'Burger is a popular fast-food meal with beef, vegetables and a soft bun.',
    category: 'Fast Food',
  ),
  Recipe(
    title: 'Pizza',
    subtitle: 'Hot pizza with pepperoni',
    imageUrl:
        'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800',
    description:
        'Pizza is one of the most famous dishes in the world with cheese and pepperoni.',
    category: 'Fast Food',
  ),
  Recipe(
    title: 'Pasta',
    subtitle: 'Creamy pasta with cheese',
    imageUrl:
        'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=800',
    description:
        'Pasta is a classic creamy dish loved by many people.',
    category: 'Fast Food',
  ),
  Recipe(
    title: 'Salad',
    subtitle: 'Fresh vegetable salad',
    imageUrl:
        'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=800',
    description:
        'Salad is a fresh and healthy choice, perfect for a light meal.',
    category: 'Salads',
  ),
  Recipe(
    title: 'Cake',
    subtitle: 'Soft chocolate dessert',
    imageUrl:
        'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=800',
    description:
        'Cake is a sweet dessert that goes well with tea or coffee.',
    category: 'Dessert',
  ),
  Recipe(
    title: 'Orange Juice',
    subtitle: 'Fresh cold drink',
    imageUrl:
        'https://images.unsplash.com/photo-1600271886742-f049cd451bba?w=800',
    description:
        'Orange juice is a refreshing drink full of vitamins.',
    category: 'Drinks',
  ),
  Recipe(
    title: 'Healthy Bowl',
    subtitle: 'Nutritious healthy meal',
    imageUrl:
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800',
    description:
        'Healthy bowl includes vegetables, grains and protein.',
    category: 'Healthy',
  ),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yummy App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'All';
  String searchText = '';

  List<Recipe> get filteredRecipes {
    return recipes.where((recipe) {
      final byCategory = selectedCategory == 'All' ||
          recipe.category == selectedCategory;

      final text = searchText.toLowerCase();
      final bySearch = recipe.title.toLowerCase().contains(text) ||
          recipe.subtitle.toLowerCase().contains(text) ||
          recipe.category.toLowerCase().contains(text);

      return byCategory && bySearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yummy App'),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Find Your Favorite Food',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              TextField(
                onChanged: (value) => setState(() => searchText = value),
                decoration: InputDecoration(
                  hintText: 'Search recipes...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Categories',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 110,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = selectedCategory == category.name;

                    return Material(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(18),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () {
                          setState(() => selectedCategory = category.name);
                        },
                        child: SizedBox(
                          width: 120,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                category.icon,
                                size: 32,
                                color: isSelected ? Colors.white : Colors.black87,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                category.name,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color:
                                      isSelected ? Colors.white : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Popular Recipes (${filteredRecipes.length})',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              if (filteredRecipes.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: Text(
                      'No recipes found',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ...filteredRecipes.map(
                (recipe) => RecipeCard(
                  recipe: recipe,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RecipeDetailScreen(recipe: recipe),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onTap;

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              recipe.imageUrl,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.restaurant),
                title: Text(recipe.title),
                subtitle: Text('${recipe.subtitle}\n${recipe.category}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;

    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.title),
        actions: [
          IconButton(
            onPressed: () {
              setState(() => isFavorite = !isFavorite);
            },
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: ListView(
            children: [
              Image.network(
                recipe.imageUrl,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recipe.title,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      recipe.subtitle,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      recipe.category,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      recipe.description,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Ingredients',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('• Main ingredient'),
                    const Text('• Fresh vegetables'),
                    const Text('• Sauce'),
                    const Text('• Cheese or spices'),
                    const SizedBox(height: 24),
                    const Text(
                      'Steps',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('1. Prepare the ingredients.'),
                    const Text('2. Cook the dish carefully.'),
                    const Text('3. Add seasoning and sauce.'),
                    const Text('4. Serve and enjoy your meal.'),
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