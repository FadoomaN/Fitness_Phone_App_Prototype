
import 'recipe.dart';

abstract class RecipeService {
  Future<List<Recipe>> getRecipes();
}
