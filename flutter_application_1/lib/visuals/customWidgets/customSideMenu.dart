import 'package:material_ui/material_ui.dart';

class SideMenu extends StatelessWidget {
  final String title;
  final List<Widget> menuItems;

  const SideMenu({
    super.key,
    required this.title,
    required this.menuItems,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Divider(),

            ...menuItems,

            const Spacer(),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Back to Main Menu'),
              onTap: () {
                Navigator.pop(context); // Stänger menyn
                Navigator.pop(context);
                // Navigation till Main Menu
                
                // kopplas in via visualController.dart
              },
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}