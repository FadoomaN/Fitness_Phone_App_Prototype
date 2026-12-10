
import 'package:material_ui/material_ui.dart';
import '../customWidgets/custom_widgets.dart';

class SettingsMenu extends StatelessWidget {
  const SettingsMenu({super.key});


  static const Color background = Color(0xFF17191F);
  static const Color cardColor = Color(0xFF292D36);

  @override
  Widget build(BuildContext context) {

    // Settings data
    final List<({String title, IconData icon, Color color})> settings = [
      (
        title: 'Profile',
        icon: Icons.person_outline,
        color: Colors.orange,
      ),
      (
        title: 'Notifications',
        icon: Icons.notifications_outlined,
        color: Colors.blue,
      ),
      (
        title: 'Appearance',
        icon: Icons.palette_outlined,
        color: Colors.red,
      ),
      (
        title: 'Language',
        icon: Icons.language,
        color: Colors.white,
      ),
      (
        title: 'Units',
        icon: Icons.straighten,
        color: Colors.orange,
      ),
      (
        title: 'Privacy & Data',
        icon: Icons.shield_outlined,
        color: Colors.blue,
      ),
      (
        title: 'Help & Support',
        icon: Icons.help_outline,
        color: Colors.white,
      ),
      (
        title: 'About',
        icon: Icons.info_outline,
        color: Colors.white,
      ),
    ];

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: background,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),

          child: ListView(
            padding: const EdgeInsets.all(20),

            children: [
              const Text(
                'Your preferences.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              // Generate buttons automatically
              for (final setting in settings) ...[
                CustomButton(
                  text: setting.title,
                  icon: setting.icon,
                  iconColor: setting.color,
                  backgroundColor: cardColor,
                  width: double.infinity,
                  height: 65,
                  onPressed: () {
                    debugPrint('${setting.title} pressed');
                  },
                ),

                const SizedBox(height: 12),
              ],

              const SizedBox(height: 12),

              CustomButton(
                text: 'Log out',
                icon: Icons.logout,
                backgroundColor: const Color(0xFF3A2529),
                textColor: const Color(0xFFFF8C8C),
                width: double.infinity,
                height: 60,
                onPressed: () {
                  debugPrint('Log out pressed');
                },
              ),

              const SizedBox(height: 30),

              const Center(
                child: Text(
                  'MY FITNESS • Prototype v0.1',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
