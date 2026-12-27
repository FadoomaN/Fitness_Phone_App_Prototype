import 'dart:convert';
import 'package:http/http.dart' as http;
import 'recipe.dart';
import 'recipeService.dart';

class MealDBService implements RecipeService {
  final String apiKey;
  MealDBService({required this.apiKey});

  // TheMealDB doesn't provide offset-based pagination for search.php.
  // This prototype loads a new initial letter on each page: B...Z, A.
  static const String letters = 'bcdefghijklmnopqrstuvwxyza';

  @override
  Future<List<Recipe>> getRecipes({int page = 0}) async {
    if (page < 0 || page >= letters.length) return [];

    final letter = letters[page];
    final url = Uri.parse(
      'https://www.themealdb.com/api/json/v1/$apiKey/search.php?f=$letter',
    );
    final response = await http.get(url).timeout(
      const Duration(seconds: 15),
    );
    if (response.statusCode != 200) {
      throw Exception('TheMealDB error: ${response.statusCode}');
    }
    final Map<String, dynamic> data = jsonDecode(response.body);
    final meals = (data['meals'] as List<dynamic>?) ?? [];
    return meals
        .map((item) => Recipe.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
