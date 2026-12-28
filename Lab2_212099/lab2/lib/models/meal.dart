class Meal {
  final String id;
  final String name;
  final String image;
  final String category;
  final String instructions;
  final List<String> ingredients;
  final String youtube;

  Meal({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.instructions,
    required this.ingredients,
    required this.youtube,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    for (int i = 1; i <= 20; i++) {
      final ingredient = (json['strIngredient$i'] ?? '').trim();
      final measure = (json['strMeasure$i'] ?? '').trim();
      if (ingredient.isNotEmpty) {
        ingredients.add('$measure $ingredient'.trim());
      }
    }
    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      image: json['strMealThumb'],
      category: json['strCategory'] ?? '',
      instructions: json['strInstructions'] ?? '',
      ingredients: ingredients,
      youtube: (json['strYoutube'] ?? '').trim(),
    );
  }
}
