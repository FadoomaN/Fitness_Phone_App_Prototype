
import 'package:material_ui/material_ui.dart';

import '../customWidgets/custom_widgets.dart';
import 'exerciseCard.dart';
import 'exerciseDetails.dart';

import '../../logic/API/exercise/workoutXService.dart';
import '../../logic/API/exercise/exercise.dart';

class WorkoutMain extends StatefulWidget {
  const WorkoutMain({super.key});

  @override
  State<WorkoutMain> createState() => _WorkoutMainState();
}

class _WorkoutMainState extends State<WorkoutMain> {
  static const String apiKey =
      String.fromEnvironment('WORKOUTX_KEY');

  static const Color backgroundColor = Color(0xFFF7F5F2);

  late final WorkoutXService exerciseService;
  late final Future<List<Exercise>> exercisesFuture;

  @override
  void initState() {
    super.initState();

    exerciseService = WorkoutXService(apiKey: apiKey);

    exercisesFuture = exerciseService.getExercises(
      limit: 10,
    );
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
          _menuItem(
            context,
            Icons.fitness_center,
            'Workouts',
          ),
          _menuItem(
            context,
            Icons.favorite_border,
            'Favorites',
          ),
          _menuItem(
            context,
            Icons.calendar_month,
            'My Planner',
          ),
          _menuItem(
            context,
            Icons.history,
            'History',
          ),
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
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.menu,
                          size: 30,
                        ),
                        onPressed: () {
                          Scaffold.of(
                            scaffoldContext,
                          ).openDrawer();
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
                          borderRadius:
                              BorderRadius.circular(26),
                          border: Border.all(
                            color: const Color(0xFFE5E1DA),
                          ),
                        ),
                        child: const Column(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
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
                              mainAxisAlignment:
                                  MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.circle,
                                  size: 9,
                                ),
                                SizedBox(width: 7),
                                Icon(
                                  Icons.circle_outlined,
                                  size: 9,
                                ),
                                SizedBox(width: 7),
                                Icon(
                                  Icons.circle_outlined,
                                  size: 9,
                                ),
                                SizedBox(width: 7),
                                Icon(
                                  Icons.circle_outlined,
                                  size: 9,
                                ),
                                SizedBox(width: 7),
                                Icon(
                                  Icons.circle_outlined,
                                  size: 9,
                                ),
                              ],
                            ),

                            SizedBox(height: 14),
                          ],
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Exercise grid from WorkoutX API
                      FutureBuilder<List<Exercise>>(
                        future: exercisesFuture,
                        builder: (context, snapshot) {
                          // Loading
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(32),
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }

                          // Error
                          if (snapshot.hasError) {
                            return Center(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Text(
                                  'Failed to load exercises:\n'
                                  '${snapshot.error}',
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            );
                          }

                          final exercises =
                              snapshot.data ?? <Exercise>[];

                          // Empty result
                          if (exercises.isEmpty) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(24),
                                child: Text(
                                  'No exercises found',
                                ),
                              ),
                            );
                          }

                          // Exercise cards
                          return GridView.builder(
                            shrinkWrap: true,
                            physics:
                                const NeverScrollableScrollPhysics(),
                            itemCount: exercises.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 18,
                              childAspectRatio: 0.95,
                            ),
                            itemBuilder: (context, index) {
                              final exercise =
                                  exercises[index];

                              return ExerciseCard(
                                name: exercise.name,
                                imageUrl: exercise.imageUrl,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ExerciseDetails(
                                        exercise: exercise,
                                      ),
                                    ),
                                  );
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

  // Reusable navigation item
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
