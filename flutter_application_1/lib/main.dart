import 'package:material_ui/material_ui.dart';
import 'visuals/mainMenuVisuals/mainMenu.dart';
import 'logic/food/nutritionLogic.dart';
imp


void main() async {

 print("App Starting");

/*
    runApp(MaterialApp(
        title: 'Workout App',
        theme: ThemeData(
            primarySwatch: Colors.blue,
        ),
        home: MainMenu(),
        ));
 */

  await nutritioLogic().fetchData();
}
