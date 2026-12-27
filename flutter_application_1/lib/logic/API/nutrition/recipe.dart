
class Recipe {
  final String id;
  final String name;
  final String? imageUrl;
  final String? instructions;
  final String? category;
  final String? area;
  final String? videoUrl;
  final List<String> ingredients;

  final double? calories;
  final double? protein;
  final double? carbs;
  final double? fat;

  const Recipe({
    required this.id,
    required this.name,
    this.imageUrl,
    this.instructions,
    this.category,
    this.area,
    this.videoUrl,
    this.ingredients = const [],
    this.calories,
    this.protein,
    this.carbs,
    this.fat,
  });

  static Map<String, dynamic> _map(dynamic value) {
    return value is Map
        ? Map<String, dynamic>.from(value)
        : <String, dynamic>{};
  }

  static List<dynamic> _list(dynamic value) {
    if (value == null) return [];
    return value is List ? value : [value];
  }

  static double? _number(dynamic value) {
    return double.tryParse(value?.toString() ?? '');
  }

  factory Recipe.fromFatSecret(Map<String, dynamic> json) {
    final types = _list(
      _map(json['recipe_types'])['recipe_type'],
    );

    final images = _list(
      _map(json['recipe_images'])['recipe_image'],
    );

    final searchNutrition = _map(json['recipe_nutrition']);
    final servings = _list(
      _map(json['serving_sizes'])['serving'],
    );

    final nutrition = searchNutrition.isNotEmpty
        ? searchNutrition
        : servings.isNotEmpty
            ? _map(servings.first)
            : <String, dynamic>{};

    final detailedIngredients = _list(
      _map(json['ingredients'])['ingredient'],
    );

    final searchIngredients = _list(
      _map(json['recipe_ingredients'])['ingredient'],
    );

    final rawIngredients = detailedIngredients.isNotEmpty
        ? detailedIngredients
        : searchIngredients;

    final ingredients = rawIngredients.map((item) {
      if (item is Map) {
        return (item['ingredient_description'] ??
                item['food_name'] ??
                '')
            .toString();
      }
      return item.toString();
    }).where((item) => item.trim().isNotEmpty).toList();

    final directions = _list(
      _map(json['directions'])['direction'],
    );

    final instructions = directions.asMap().entries.map((entry) {
      final direction = _map(entry.value);
      final description =
          direction['direction_description']?.toString() ?? '';

      return '${entry.key + 1}. $description';
    }).where((text) => text.trim().isNotEmpty).join('\n\n');

    final image = json['recipe_image'] ??
        (images.isEmpty ? null : images.first);

    return Recipe(
      id: json['recipe_id']?.toString() ?? '',
      name: json['recipe_name']?.toString() ?? 'Unknown recipe',
      imageUrl: image?.toString(),
      instructions: instructions.isEmpty ? null : instructions,
      category: types.isEmpty ? null : types.first.toString(),
      ingredients: ingredients,
      calories: _number(nutrition['calories']),
      protein: _number(nutrition['protein']),
      carbs: _number(nutrition['carbohydrate']),
      fat: _number(nutrition['fat']),
    );
  }

  // Compatibility with the old TheMealDB service.
  factory Recipe.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];

    for (int i = 1; i <= 20; i++) {
      final ingredient =
          (json['strIngredient$i'] ?? '').toString().trim();

      final measure =
          (json['strMeasure$i'] ?? '').toString().trim();

      if (ingredient.isNotEmpty) {
        ingredients.add(
          measure.isEmpty ? ingredient : '$measure $ingredient',
        );
      }
    }

    return Recipe(
      id: json['idMeal']?.toString() ?? '',
      name: json['strMeal']?.toString() ?? 'Unknown recipe',
      imageUrl: json['strMealThumb']?.toString(),
      instructions: json['strInstructions']?.toString(),
      category: json['strCategory']?.toString(),
      area: json['strArea']?.toString(),
      videoUrl: json['strYoutube']?.toString(),
      ingredients: ingredients,
    );
  }
}
