import 'package:material_ui/material_ui.dart';
import '../visuals/settingsVisuals/settingsMenu.dart';
import '../visuals/workoutApp/workoutMain.dart';
import '../visuals/nutritionApp/nutritionMain.dart';


final class VisualController {

  VisualController();

  static void trainingButtonPressed(BuildContext context) {
    print("Training button pressed");
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const WorkoutMain()),
    );
  }

  static void nutritionButtonPressed(BuildContext context) {
    print("Nutrition button pressed");
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const NutritionMain()),
    );
  }

  static void progressButtonPressed(BuildContext context) {
    print("Progress button pressed");
  }

  static void galleryButtonPressed(BuildContext context) {
    print("Gallery button pressed");
  }

  static void rewardsButtonPressed(BuildContext context) {
    print("Rewards button pressed");
  }
  
  static void settingsButtonPressed(BuildContext context) {
    print("Settings button pressed");
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SettingsMenu()),
    );
    

  }

}