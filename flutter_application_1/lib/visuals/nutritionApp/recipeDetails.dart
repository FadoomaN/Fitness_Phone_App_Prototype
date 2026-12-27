
import 'package:material_ui/material_ui.dart';

import '../customWidgets/custom_widgets.dart';
import 'recipeCard.dart';

import '../../logic/API/nutrition/recipeServiceFactory.dart';
import '../../logic/API/nutrition/recipe.dart';

class NutritionMain extends StatefulWidget {
  const NutritionMain({super.key});

  @override
  State<NutritionMain> createState() => _NutritionMainState();
}

class _NutritionMainState extends State<NutritionMain> {
  static const Color backgroundColor = Color(0xFFF7F5F2);

  late Future<List<Recipe>> recipesFuture;

  @override
  void initState() {
    super.initState();
    recipesFuture = RecipeServiceFactory.getRecipes();
  }

  void retryLoading() {
    RecipeServiceFactory.clearCache();

    setState(() {
      recipesFuture = RecipeServiceFactory.getRecipes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      drawerScrimColor: Colors.black54,

      // Sliding hamburger menu
      drawer: SideMenu(
        title: 'Nutrition',
        menuItems: [
          _menuItem(context, Icons.restaurant_menu, 'Recipes'),
          _menuItem(context, Icons.favorite_border, 'Favorites'),
          _menuItem(context, Icons.calendar_month, 'My Planner'),
          _menuItem(context, Icons.history, 'History'),
        ],
      ),

      body: SafeArea(
        child: Builder(
          builder: (scaffoldContext) {
            return Column(
              children: [
                // Top navigation
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.menu, size: 30),
                        onPressed: () {
                          Scaffold.of(scaffoldContext).openDrawer();
                        },
                      ),

                      IconButton(
                        icon: const Icon(
                          Icons.account_circle_outlined,
                          size: 30,
                        ),
                        onPressed: () {
                          debugPrint('Profile pressed');
                        },
                      ),
                    ],
                  ),
                ),

                // Scrollable content
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                    ),
                    children: [
                      // Today's Pick
                      Container(
                        height: 170,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(26),
                          border: Border.all(
                            color: const Color(0xFFE5E1DA),
                          ),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Spacer(),
                            Text(
                              "Today's Pick",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.circle, size: 9),
                                SizedBox(width: 7),
                                Icon(Icons.circle_outlined, size: 9),
                                SizedBox(width: 7),
                                Icon(Icons.circle_outlined, size: 9),
                                SizedBox(width: 7),
                                Icon(Icons.circle_outlined, size: 9),
                              ],
                            ),
                            SizedBox(height: 14),
                          ],
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Recipes from TheMealDB
                      FutureBuilder<List<Recipe>>(
                        future: recipesFuture,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(32),
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }

                          if (snapshot.hasError) {
                            return Center(
                              child: Column(
                                children: [
                                  const Text(
                                    'Failed to load recipes',
                                  ),
                                  const SizedBox(height: 12),
                                  ElevatedButton(
                                    onPressed: retryLoading,
                                    child: const Text('Retry'),
                                  ),
                                ],
                              ),
                            );
                          }

                          final recipes = snapshot.data ?? <Recipe>[];

                          if (recipes.isEmpty) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(24),
                                child: Text('No recipes found'),
                              ),
                            );
                          }

                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: recipes.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 18,
                              childAspectRatio: 0.95,
                            ),
                            itemBuilder: (context, index) {
                              final recipe = recipes[index];

                              return RecipeCard(
                                name: recipe.name,
                                imageUrl: recipe.imageUrl,
                                onTap: () {
                                  _showRecipeDetails(context, recipe);
                                },
                              );
                            },
                          );
                        },
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // Temporary recipe details dialog
  void _showRecipeDetails(BuildContext context, Recipe recipe) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(recipe.name),
          content: SizedBox(
            width: 400,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (recipe.imageUrl != null)
                    Image.network(
                      recipe.imageUrl!,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.restaurant);
                      },
                    ),

                  const SizedBox(height: 16),

                  if (recipe.category != null)
                    Text('Category: ${recipe.category}'),

                  if (recipe.area != null)
                    Text('Cuisine: ${recipe.area}'),

                  const SizedBox(height: 16),

                  const Text(
                    'Ingredients',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  for (final ingredient in recipe.ingredients)
                    Text('• $ingredient'),

                  const SizedBox(height: 16),

                  const Text(
                    'Instructions',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    recipe.instructions ?? 'No instructions available.',
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _menuItem(
    BuildContext context,
    IconData icon,
    String title,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        debugPrint('$title pressed');
      },
    );
  }
}
