import 'package:material_ui/material_ui.dart';

import '../customWidgets/custom_widgets.dart';
import 'exerciseCard.dart';
import 'exerciseDetails.dart';

import '../../logic/API/exercise/exerciseServiceFactory.dart';
import '../../logic/API/exercise/exercise.dart';

class WorkoutMain extends StatefulWidget {
  const WorkoutMain({super.key});

  @override
  State<WorkoutMain> createState() => _WorkoutMainState();
}

class _WorkoutMainState extends State<WorkoutMain> {
  static const Color backgroundColor = Color(0xFFF7F5F2);
  static const int pageSize = 10;
  final List<Exercise> exercises = [];
  int offset = 0;
  bool isLoading = false;
  bool hasMore = true;
  String? loadError;

  @override
  void initState() {
    super.initState();
    loadMoreExercises();
  }

  Future<void> loadMoreExercises() async {
    if (isLoading || !hasMore) return;
    setState(() {
      isLoading = true;
      loadError = null;
    });
    try {
      final next = await ExerciseServiceFactory.instance.getExercises(
        limit: pageSize,
        offset: offset,
      );
      if (!mounted) return;
      setState(() {
        final ids = exercises.map((e) => e.id).toSet();
        exercises.addAll(next.where((e) => ids.add(e.id)));
        offset += next.length;
        if (next.length < pageSize) hasMore = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => loadError = error.toString());
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      drawerScrimColor: Colors.black54,

      // Sliding hamburger menu
      drawer: SideMenu(
        title: 'Training',
        menuItems: [
          _menuItem(context, Icons.fitness_center, 'Workouts'),
          _menuItem(context, Icons.favorite_border, 'Favorites'),
          _menuItem(context, Icons.calendar_month, 'My Planner'),
          _menuItem(context, Icons.history, 'History'),
        ],
      ),

      // Main content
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
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    children: [
                      // Today's Pick
                      Container(
                        height: 170,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(26),
                          border: Border.all(color: const Color(0xFFE5E1DA)),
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

                      // Cached pages stay visible as more exercises load
                      _buildExercises(),
                      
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

  Widget _buildExercises() {
    return Column(
      children: [
        if (exercises.isNotEmpty)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: exercises.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 18,
              childAspectRatio: 0.95,
            ),
            itemBuilder: (context, index) {
              final exercise = exercises[index];
              return ExerciseCard(
                name: exercise.name,
                imageUrl: exercise.imageUrl,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExerciseDetails(exercise: exercise),
                  ),
                ),
              );
            },
          ),
        if (exercises.isEmpty && !isLoading && loadError == null)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text('No exercises found'),
          ),
        if (loadError != null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Failed to load exercises.\\n$loadError',
              textAlign: TextAlign.center,
            ),
          ),
        if (hasMore || isLoading)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: loadMoreExercises,
                    child: Text(loadError == null ? 'Load More' : 'Retry'),
                  ),
          ),
      ],
    );
  }

  // Reusable navigation item
  Widget _menuItem(BuildContext context, IconData icon, String title) {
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
