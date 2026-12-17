import 'package:material_ui/material_ui.dart';
import '../../logic/visualController.dart';
import '../customWidgets/animations/animatedButton.dart';

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  static const Color background = Color(0xFFF7F5F2);

  static const String imagePath =
      'lib/assets/images/mainMenu/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0x00d7dce2),

      body: SafeArea(
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            scrollbars: false,
          ),

          child: LayoutBuilder(
            builder: (context, limits) {
              final isTablet = limits.maxWidth >= 600;

              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isTablet ? 700 : 500,
                  ),

                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(12),

                    child: Column(
                      children: [
                        // Profile dropdown
                        Align(
                          alignment: Alignment.centerRight,

                          child: PopupMenuButton<String>(
                            tooltip: 'Account',
                            color: Colors.white,
                            offset: const Offset(0, 60),

                            onSelected: (choice) {
                              if (choice == 'settings') {
                                VisualController
                                    .settingsButtonPressed(context);
                              }

                              if (choice == 'profile') {
                                debugPrint('Profile pressed');
                              }
                            },

                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: 'profile',
                                child: Text('My Profile'),
                              ),

                              PopupMenuItem(
                                value: 'settings',
                                child: Text('Settings'),
                              ),
                            ],

                            child: Container(
                              width: 58,
                              height: 58,

                              decoration: BoxDecoration(
                                color: const Color(0xFFF0EAE3),
                                shape: BoxShape.circle,

                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(
                                      alpha: 0.12,
                                    ),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),

                              child: const Icon(
                                Icons.person,
                                size: 33,
                                color: Color(0xFF626262),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Daily motivation
                        ClipRRect(
                          borderRadius: BorderRadius.circular(22),

                          child: AspectRatio(
                            aspectRatio: isTablet ? 1.5 : 1.05,

                            child: Image.asset(
                              '${imagePath}temporary_motivation.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Animated menu buttons
                        GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          childAspectRatio: 1,
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics:
                              const NeverScrollableScrollPhysics(),

                          children: [
                            AnimatedImageButton(
                              name: 'training',
                              imagePath: '${imagePath}exercise.png',
                              onPressed: () {
                                VisualController
                                    .trainingButtonPressed(context);
                              },
                            ),

                            AnimatedImageButton(
                              name: 'nutrition',
                              imagePath: '${imagePath}nutrition.png',
                              onPressed: () {
                                VisualController
                                    .nutritionButtonPressed(context);
                              },
                            ),

                            AnimatedImageButton(
                              name: 'progress',
                              imagePath: '${imagePath}progress.png',
                              onPressed: () {
                                VisualController
                                    .progressButtonPressed(context);
                              },
                            ),

                            AnimatedImageButton(
                              name: 'rewards',
                              imagePath: '${imagePath}rewards.png',
                              onPressed: () {
                                VisualController
                                    .rewardsButtonPressed(context);
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
