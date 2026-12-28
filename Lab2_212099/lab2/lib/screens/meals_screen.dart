import 'package:flutter/material.dart';
import '../services/meal_service.dart';
import '../widgets/food_image.dart';
import 'recipe_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  late final allMeals = MealService.meals(widget.category, '');
  late var meals = allMeals;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Пребарај јадења',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              final query = value.trim();
              setState(() {
                meals = query.isEmpty
                    ? allMeals
                    : MealService.meals(widget.category, query);
              });
            },
          ),
        ),
        Expanded(
            child: FutureBuilder(
          future: meals,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError)
              return const Center(child: Text('Грешка при вчитување'));
            final items = snapshot.data!;
            if (items.isEmpty) return const Center(child: Text('Нема јадења'));
            return GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 220,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final meal = items[index];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => RecipeScreen(id: meal.id)));
                    },
                    child: Column(children: [
                      Expanded(child: FoodImage(url: meal.image)),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(meal.name,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis),
                      ),
                    ]),
                  ),
                );
              },
            );
          },
        )),
      ]),
    );
  }
}
