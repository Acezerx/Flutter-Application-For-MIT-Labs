import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealService {
  static Future<Map<String, dynamic>> getData(String endpoint,
      [Map<String, String>? params]) async {
    final url =
        Uri.https('www.themealdb.com', '/api/json/v1/1/$endpoint.php', params);
    final response = await http.get(url).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('Грешка при вчитување');
    }
    return jsonDecode(utf8.decode(response.bodyBytes));
  }

  static Future<List<Category>> categories() async {
    final data = await getData('categories');
    return [for (final item in data['categories']) Category.fromJson(item)];
  }

  static Future<List<Meal>> meals(String category, String query) async {
    final data = query.isEmpty
        ? await getData('filter', {'c': category})
        : await getData('search', {'s': query});
    return [
      for (final item in data['meals'] ?? [])
        if (query.isEmpty || item['strCategory'] == category)
          Meal.fromJson(item)
    ];
  }

  static Future<Meal> recipe(String? id) async {
    final data = id == null
        ? await getData('random')
        : await getData('lookup', {'i': id});
    return Meal.fromJson(data['meals'][0]);
  }
}
