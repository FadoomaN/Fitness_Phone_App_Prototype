
import 'package:material_ui/material_ui.dart';
import '../customWidgets/custom_widgets.dart';
import 'recipeCard.dart';

class NutritionMain extends StatelessWidget {
  const NutritionMain({super.key});

  static const Color backgroundColor = Color(0xFFF7F5F2);

  @override
  Widget build(BuildContext context) {
    final meals = [
      'Chicken & Rice',
      'Eggs & Toast',
      'Beef & Potatoes',
      'Tuna Pasta',
      'Greek Yogurt',
      'Salmon & Rice',
    ];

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

                      // Meal grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: meals.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 18,
                          childAspectRatio: 0.95,
                        ),
                        itemBuilder: (context, index) {
                          return RecipeCard(
                            name: meals[index],
                            onTap: () {
                              debugPrint('${meals[index]} pressed');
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

  Widget _mealCard(String title) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFE5E1DA),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Icon(
                Icons.restaurant,
                size: 42,
                color: const Color(0xFF52685D),
              ),
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 6,
            ),
            decoration: const BoxDecoration(
              color: Color(0xFFF0EAE3),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(21),
                bottomRight: Radius.circular(21),
              ),
            ),
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
