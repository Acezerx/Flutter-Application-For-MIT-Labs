import 'package:flutter/material.dart';
import '../services/meal_service.dart';
import '../widgets/food_image.dart';
import 'meals_screen.dart';
import 'recipe_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final categories = MealService.categories();
  String query = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Категории'),
        actions: [
          IconButton(
            tooltip: 'Случаен рецепт',
            icon: const Icon(Icons.shuffle),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RecipeScreen()));
            },
          ),
        ],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Пребарај категории',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (value) =>
                setState(() => query = value.trim().toLowerCase()),
          ),
        ),
        Expanded(
            child: FutureBuilder(
          future: categories,
          builder: (context, snapshot) {
            if (snapshot.hasError)
              return const Center(child: Text('Грешка при вчитување'));
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            final items = snapshot.data!
                .where((c) => c.name.toLowerCase().contains(query))
                .toList();
            if (items.isEmpty)
              return const Center(child: Text('Нема категории'));
            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final category = items[index];
                return Card(
                    child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: SizedBox(
                      width: 84,
                      height: 56,
                      child: FoodImage(url: category.image)),
                  title: Text(category.name),
                  subtitle: Text(category.description,
                      maxLines: 3, overflow: TextOverflow.ellipsis),
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>
                                MealsScreen(category: category.name)));
                  },
                ));
              },
            );
          },
        )),
      ]),
    );
  }
}
