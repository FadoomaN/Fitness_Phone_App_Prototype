
import '../apiConfig.dart';
import '../shared/cachedService.dart';

import 'recipe.dart';
import 'recipeService.dart';
import 'mealDBService.dart';

class RecipeServiceFactory {
  static final CachedService<List<Recipe>> _cache =
      CachedService<List<Recipe>>();

  static final RecipeService instance = _createService();

  static RecipeService _createService() {
    switch (selectedNutritionApi) {
      case NutritionApi.mealDB:
        return MealDBService(apiKey: mealDBKey);

      case NutritionApi.ownApi:
        throw UnimplementedError(
          'Own nutrition API is not implemented yet.',
        );
    }
  }

  static Future<List<Recipe>> getRecipes() {
    return _cache.get(
      'recipes',
      () => instance.getRecipes(),
    );
  }

  static void clearCache() {
    _cache.clearCache();
  }
}
