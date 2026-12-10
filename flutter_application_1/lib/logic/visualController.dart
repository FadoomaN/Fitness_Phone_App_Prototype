import 'package:material_ui/material_ui.dart';
import '../visuals/customWidgets/custom_widgets.dart';
import '../visuals/settingsVisuals/settingsMenu.dart';


final class VisualController {

  VisualController();

  static void trainingButtonPressed() {
    print("Training button pressed");

  }

  static void nutritionButtonPressed() {
    print("Nutrition button pressed");
  }

  static void progressButtonPressed() {
    print("Progress button pressed");
  }

  static void galleryButtonPressed() {
    print("Gallery button pressed");
  }
  static void settingsButtonPressed(BuildContext context) {
    print("Settings button pressed");
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SettingsMenu()),
    );
    

  }

}