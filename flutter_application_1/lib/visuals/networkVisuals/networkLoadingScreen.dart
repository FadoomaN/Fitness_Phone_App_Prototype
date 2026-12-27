
import 'package:material_ui/material_ui.dart';

import '../../logic/network.dart';
import '../mainMenuVisuals/mainMenu.dart';

class NetworkLoading extends StatefulWidget {
  const NetworkLoading({super.key});

  @override
  State<NetworkLoading> createState() =>
      _NetworkLoadingState();
}

class _NetworkLoadingState extends State<NetworkLoading> {
  bool isConnected = false;

  @override
  void initState() {
    super.initState();
    checkConnection();
  }

  Future<void> checkConnection() async {
    final networkService = network();

    while (mounted && !isConnected) {
      try {
        final connected =
            await networkService.checkNetworkConnection();

        if (!mounted) return;

        if (connected) {
          setState(() {
            isConnected = true;
          });

          return;
        }
      } catch (error) {
        debugPrint('Network check failed: $error');
      }

      // Retry after 5 seconds
      await Future.delayed(
        const Duration(seconds: 5),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // When connected, show the main menu
    if (isConnected) {
      return const MainMenu();
    }

    // Loading screen
    return const Scaffold(
      backgroundColor: Color(0xFFF7F5F2),

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(24),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.wifi,
                  size: 70,
                  color: Color(0xFF52685D),
                ),

                SizedBox(height: 30),

                Text(
                  'Connecting to Internet',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF263B32),
                  ),
                ),

                SizedBox(height: 12),

                Text(
                  'Trying to connect to the internet...',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF52685D),
                  ),
                ),

                SizedBox(height: 30),

                CircularProgressIndicator(
                  color: Color(0xFF52685D),
                ),

                SizedBox(height: 20),

                Text(
                  'We will continue automatically once connected.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
