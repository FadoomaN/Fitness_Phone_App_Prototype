import 'package:material_ui/material_ui.dart';
import 'visuals/mainMenuVisuals/mainMenu.dart';
import 'logic/network.dart';



void main() async {

  print("App Starting");
  print("Checking network connection...");

  while(!await network().checkNetworkConnection()) {
    print("No internet connection. Retrying in 5 seconds...");
    await Future.delayed(Duration(seconds: 5));
  }

  print("Internet connection established.");

  runApp(MaterialApp(
      title: 'Workout App',
      theme: ThemeData(
          primarySwatch: Colors.blue,
      ),
      home: MainMenu(),
      ));


}
