
import 'package:material_ui/material_ui.dart';
import '../customWidgets/custom_widgets.dart';
import 'recipeCard.dart';
import 'recipeDetails.dart';
import '../../logic/API/nutrition/recipeServiceFactory.dart';
import '../../logic/API/nutrition/recipe.dart';

class NutritionMain extends StatefulWidget {
  const NutritionMain({super.key});

  @override
  State<NutritionMain> createState() => _NutritionMainState();
}

class _NutritionMainState extends State<NutritionMain> {
  static const Color backgroundColor = Color(0xFFF7F5F2);
  static const int totalPages = 10;

  final List<Recipe> recipes = [];
  int page = 0;
  bool isLoading = false;
  bool hasMore = true;
  String? loadError;

  @override
  void initState() {
    super.initState();
    loadMoreRecipes();
  }

  
Future<void> loadMoreRecipes() async {
  if (isLoading || !hasMore) return;

  setState(() {
    isLoading = true;
    loadError = null;
  });

  try {
    final next = await RecipeServiceFactory.getRecipes(
      page: page,
    );

    if (!mounted) return;

    setState(() {
      final ids = recipes.map((r) => r.id).toSet();

      recipes.addAll(
        next.where((recipe) => ids.add(recipe.id)),
      );

      // Next API page.
      page++;

      // FatSecret returns at most 10 per request.
      hasMore = next.length == totalPages;
    });
  } catch (error) {
    if (!mounted) return;

    setState(() {
      loadError = error.toString();
    });
  } finally {
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }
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
                      _buildRecipes(),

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

  Widget _buildRecipes() {
    return Column(
      children: [
        if (recipes.isNotEmpty)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: recipes.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RecipeDetails(recipe: recipe),
                    ),
                  );
                },
              );
            },
          ),
        if (recipes.isEmpty && !isLoading && loadError == null)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text('No recipes found'),
          ),
        if (loadError != null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Failed to load recipes.\n$loadError',
              textAlign: TextAlign.center,
            ),
          ),
        if (hasMore || isLoading)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: loadMoreRecipes,
                    child: Text(loadError == null ? 'Load More' : 'Retry'),
                  ),
          ),
      ],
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
