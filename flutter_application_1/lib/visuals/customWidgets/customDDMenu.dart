
import 'package:material_ui/material_ui.dart';

class CustomDropdownMenu extends StatelessWidget {
  // Menu content
  final List<String> options;
  final ValueChanged<String>? onSelected;

  // Design
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final double iconSize;

  const CustomDropdownMenu({
    super.key,
    required this.options,
    this.onSelected,
    this.icon = Icons.account_circle_outlined,
    this.iconColor = Colors.white,
    this.backgroundColor = const Color(0xFF292D36),
    this.iconSize = 30,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(
        icon,
        color: iconColor,
        size: iconSize,
      ),
      color: backgroundColor,
      tooltip: 'Open menu',
      onSelected: onSelected,
      itemBuilder: (context) {
        return options.map((option) {
          return PopupMenuItem<String>(
            value: option,
            child: Text(
              option,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          );
        }).toList();
      },
    );
  }
}
