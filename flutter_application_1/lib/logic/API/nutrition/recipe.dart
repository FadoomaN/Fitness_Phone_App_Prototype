class Recipe {
  final String id;
  final String name;
  final String? imageUrl;
  final String? instructions;
  final String? category;
  final String? area;
  final String? videoUrl;
  final List<String> ingredients;

  const Recipe({
    required this.id,
    required this.name,
    this.imageUrl,
    this.instructions,
    this.category,
    this.area,
    this.videoUrl,
    this.ingredients = const [],
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    for (var i = 1; i <= 20; i++) {
      final item = (json['strIngredient$i'] ?? '').toString().trim();
      final measure = (json['strMeasure$i'] ?? '').toString().trim();
      if (item.isNotEmpty) {
        ingredients.add(measure.isEmpty ? item : '$measure $item');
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
