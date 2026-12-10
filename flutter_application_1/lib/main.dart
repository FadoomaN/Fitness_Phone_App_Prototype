import 'package:material_ui/material_ui.dart';
import './visuals/mainMenu.dart';


void main() {

 print("App Starting");

    runApp(MaterialApp(
        title: 'Workout App',
        theme: ThemeData(
            primarySwatch: Colors.blue,
        ),
        home: MainMenu(),
        ));
 
}
