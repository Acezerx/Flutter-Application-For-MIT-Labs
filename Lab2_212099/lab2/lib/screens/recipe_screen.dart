import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/meal_service.dart';
import '../widgets/food_image.dart';

class RecipeScreen extends StatefulWidget {
  final String? id;

  const RecipeScreen({super.key, this.id});

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  late final recipe = MealService.recipe(widget.id);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: Text(widget.id == null ? 'Случаен рецепт' : 'Рецепт')),
      body: FutureBuilder(
        future: recipe,
        builder: (context, snapshot) {
          if (snapshot.hasError)
            return const Center(child: Text('Грешка при вчитување'));
          if (!snapshot.hasData)
            return const Center(child: CircularProgressIndicator());
          final meal = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SizedBox(height: 230, child: FoodImage(url: meal.image)),
              const SizedBox(height: 12),
              Text(meal.name,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              if (meal.youtube.isNotEmpty)
                TextButton.icon(
                  icon: const Icon(Icons.play_circle),
                  label: const Text('YouTube'),
                  onPressed: () => launchUrl(Uri.parse(meal.youtube),
                      mode: LaunchMode.externalApplication),
                ),
              const SizedBox(height: 12),
              const Text('Состојки', style: TextStyle(fontSize: 19)),
              for (final ingredient in meal.ingredients) Text('• $ingredient'),
              const SizedBox(height: 16),
              const Text('Подготовка', style: TextStyle(fontSize: 19)),
              Text(meal.instructions),
            ],
          );
        },
      ),
    );
  }
}
