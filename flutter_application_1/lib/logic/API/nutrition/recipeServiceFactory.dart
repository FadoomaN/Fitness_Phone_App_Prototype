
import '../apiConfig.dart';
import '../shared/cachedService.dart';

import 'recipe.dart';
import 'fatSecretService.dart';

class RecipeServiceFactory {
  static final FatSecretService instance = FatSecretService(
    consumerKey: fatSecretConsumerKey,
    consumerSecret: fatSecretConsumerSecret,
  );

  static final CachedService<List<Recipe>> _cache =
      CachedService<List<Recipe>>();

  static Future<List<Recipe>> getRecipes({
    int page = 0,
  }) {
    return _cache.get(
      'recipes:$page',
      () => instance.getRecipes(page: page),
    );
  }

  static Future<Recipe> getRecipeById(String id) {
    return instance.getRecipeById(id);
  }

  static void clearCache() {
    _cache.clearCache();
  }
}
