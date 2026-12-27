import 'package:material_ui/material_ui.dart';
import '../visuals/networkVisuals/networkLoadingScreen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  print("App Starting");

  runApp(
    MaterialApp(
      title: 'Workout App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const NetworkLoading(),
    ),
  );
}