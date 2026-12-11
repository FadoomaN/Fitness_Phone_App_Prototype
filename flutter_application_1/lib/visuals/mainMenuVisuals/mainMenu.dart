import 'package:material_ui/material_ui.dart';
import '../customWidgets/custom_widgets.dart';
import '../../logic/globalVisualLogic.dart';



class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    // App colors
    const background = Color(0xFF17191F);
    const cardColor = Color(0xFF292D36);

    const orange = Color(0xFFEF9D38);
    const blue = Color(0xFF5C95E8);
    const red = Color(0xFFD95343);


    // Menu buttons
    final training = CustomButton(
      text: 'Training',
      icon: Icons.fitness_center,
      backgroundColor: cardColor,
      iconColor: orange,
      onPressed: VisualController.trainingButtonPressed,
    );

    final nutrition = CustomButton(
      text: 'Nutrition',
      icon: Icons.restaurant,
      backgroundColor: cardColor,
      iconColor: blue,
      onPressed: VisualController.nutritionButtonPressed,
    );

    final progress = CustomButton(
      text: 'Progress',
      icon: Icons.trending_up,
      backgroundColor: cardColor,
      iconColor: red,
      onPressed: VisualController.progressButtonPressed,
    );

    final gallery = CustomButton(
      text: 'Gallery',
      icon: Icons.photo_library_outlined,
      backgroundColor: cardColor,
      iconColor: Colors.white,
      onPressed: VisualController.galleryButtonPressed,
    );

    final settings = CustomButton(
      text: 'Settings',
      icon: Icons.settings_outlined,
      backgroundColor: cardColor,
      onPressed: () {
        VisualController.settingsButtonPressed(context);
      },
    );

    return Scaffold(
      backgroundColor: background,

      // Header
      appBar: AppBar(
        actions: [
          CustomDropdownMenu(
            options: ['Profile', 'Account', 'Logout'],
            onSelected: (value) {
              print('Selected: $value');
            },
          ),
          const SizedBox(width: 12),
        ],
      ),

      // Main content
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome text
                const Text(
                  'Your space.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Choose where to begin.',
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 28),

                // Four main buttons
                CustomButtonGroup(
                  layout: ButtonLayout.grid,
                  columns: 2,
                  spacing: 16,
                  buttons: [
                    training,
                    nutrition,
                    progress,
                    gallery,
                  ],
                ),

                const SizedBox(height: 16),

                // Settings button
                SizedBox(
                  width: double.infinity,
                  height: 68,
                  child: settings,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
