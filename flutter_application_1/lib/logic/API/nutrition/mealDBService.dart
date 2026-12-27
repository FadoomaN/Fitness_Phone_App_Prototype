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
    // An explicitly empty MEALDB_KEY overrides String.fromEnvironment's default.
    // Fall back to the public development key to avoid a malformed URL.
    final effectiveKey = apiKey.trim().isEmpty ? '1' : apiKey.trim();
    final url = Uri.https(
      'www.themealdb.com',
      '/api/json/v1/$effectiveKey/search.php',
      {'f': letter},
    );
    final response = await http.get(url).timeout(
      const Duration(seconds: 15),
    );
    if (response.statusCode != 200) {
      throw Exception('TheMealDB error: ${response.statusCode}');
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Unexpected TheMealDB response format.');
    }
    final meals = decoded['meals'];
    if (meals == null) return <Recipe>[];
    if (meals is! List) {
      throw const FormatException('Unexpected TheMealDB meals format.');
    }
    return meals
        .whereType<Map<String, dynamic>>()
        .map(Recipe.fromJson)
        .toList();
  }
}
