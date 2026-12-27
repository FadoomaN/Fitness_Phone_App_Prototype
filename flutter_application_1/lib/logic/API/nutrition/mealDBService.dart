
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'recipe.dart';
import 'recipeService.dart';

class MealDBService implements RecipeService {
  final String apiKey;

  MealDBService({
    required this.apiKey,
  });

  @override
  Future<List<Recipe>> getRecipes() async {
    final url = Uri.parse(
      'https://www.themealdb.com/api/json/v1/'
      '$apiKey/search.php?f=b',
    );

    final response = await http.get(url).timeout(
      const Duration(seconds: 15),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load recipes: ${response.statusCode}',
      );
    }

    final Map<String, dynamic> data =
        jsonDecode(response.body);

    final List<dynamic> meals = data['meals'] ?? [];

    return meals
        .map(
          (meal) => Recipe.fromJson(
            meal as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}
