import 'package:flutter/material.dart';

void main() {
  runApp(const CanteenApp());
}

class CanteenApp extends StatelessWidget {
  const CanteenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Canteen Explorer',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// --- MODEL CLASS ---
// Yeh class assignment ke mutabiq define ki gayi hai
class Dish {
  final String name;
  final String image;
  final String canteen;
  final String label; 
  final String price; 
  final List<String> ingredients;
  final List<String> steps;

  Dish({
    required this.name,
    required this.image,
    required this.canteen,
    required this.label,
    required this.price,
    required this.ingredients,
    required this.steps,
  });
}

// --- HARDCODED DATA ---
// Assignment me diye gaye examples ke mutabiq hardcoded data
final List<Dish> dummyDishes = [
  Dish(
    name: 'Chicken Biryani',
    image: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
    canteen: 'North Cafeteria',
    label: 'Bestseller',
    price: 'Rs. 250',
    ingredients: ['Basmati Rice', 'Chicken', 'Yogurt', 'Biryani Spices', 'Onions', 'Tomatoes'],
    steps: ['Marinate chicken with spices and yogurt.', 'Cook rice separately until 70% done.', 'Layer chicken and rice.', 'Dum for 20 minutes.', 'Serve hot with raita.'],
  ),
  Dish(
    name: 'Veg Pasta',
    image: 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
    canteen: 'Student Hub Kitchen',
    label: 'Vegetarian',
    price: 'Rs. 180',
    ingredients: ['Penne Pasta', 'Mixed Bell Peppers', 'Tomato Sauce', 'Cheese', 'Olive Oil', 'Herbs'],
    steps: ['Boil pasta until al dente.', 'Sauté vegetables in olive oil.', 'Mix in tomato sauce and herbs.', 'Add boiled pasta and cheese.', 'Serve hot.'],
  ),
  Dish(
    name: 'Chapli Kebab Wrap',
    image: 'https://images.unsplash.com/photo-1626700051175-6818013e1d4f?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
    canteen: 'Central Mess',
    label: 'Spicy',
    price: 'Rs. 150',
    ingredients: ['Minced Beef/Chicken', 'Chapli Kebab Spices', 'Tortilla/Paratha', 'Onions', 'Mint Chutney'],
    steps: ['Mix minced meat with spices.', 'Fry the chapli kebab.', 'Warm the wrap.', 'Assemble with kebab, onions, and chutney.', 'Roll tightly and serve.'],
  ),
  Dish(
    name: 'Fruit Bowl',
    image: 'https://images.unsplash.com/photo-1490474418585-ba9bad8fd0ea?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
    canteen: 'Health Corner',
    label: 'Healthy',
    price: 'Rs. 100',
    ingredients: ['Apples', 'Bananas', 'Grapes', 'Pomegranate Seeds', 'Honey', 'Chia Seeds'],
    steps: ['Wash all fruits thoroughly.', 'Chop apples and bananas.', 'Mix all fruits in a bowl.', 'Drizzle honey and sprinkle chia seeds.', 'Serve chilled.'],
  ),
];

// --- SCREEN 1: HOME SCREEN ---
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Canteen Explorer', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepOrange,
      ),
      body: ListView.builder(
        itemCount: dummyDishes.length,
        itemBuilder: (context, index) {
          final dish = dummyDishes[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            elevation: 3,
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  dish.image,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, size: 50),
                ),
              ),
              title: Text(dish.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.store, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(dish.canteen),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      dish.label,
                      style: TextStyle(color: Colors.orange.shade800, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Navigation to Detail Screen using constructor
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(dish: dish),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// --- SCREEN 2: DETAIL SCREEN ---
class DetailScreen extends StatelessWidget {
  final Dish dish;

  // Constructor parameter for passing data
  const DetailScreen({super.key, required this.dish});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(dish.name, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepOrange,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Basic Information
            Image.network(
              dish.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 250,
                color: Colors.grey.shade300,
                child: const Center(child: Icon(Icons.broken_image, size: 100)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        dish.name,
                        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        dish.price,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepOrange),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.store, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text(
                        dish.canteen,
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Tags / Labels
                  Chip(
                    label: Text(dish.label),
                    backgroundColor: Colors.orange.shade100,
                    labelStyle: TextStyle(color: Colors.orange.shade900, fontWeight: FontWeight.bold),
                  ),
                  const Divider(height: 30, thickness: 1),

                  // Ingredients Section
                  const Text('Ingredients', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ...dish.ingredients.map((ingredient) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        const Icon(Icons.circle, size: 8, color: Colors.deepOrange),
                        const SizedBox(width: 10),
                        Text(ingredient, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  )),
                  const Divider(height: 30, thickness: 1),

                  // Preparation Steps
                  const Text('Preparation Steps', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ...dish.steps.asMap().entries.map((entry) {
                    int stepIndex = entry.key + 1;
                    String stepDesc = entry.value;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundColor: Colors.deepOrange,
                            child: Text(stepIndex.toString(), style: const TextStyle(color: Colors.white, fontSize: 12)),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(stepDesc, style: const TextStyle(fontSize: 16)),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}