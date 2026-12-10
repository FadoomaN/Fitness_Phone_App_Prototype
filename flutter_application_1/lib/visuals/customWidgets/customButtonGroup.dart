
import 'package:material_ui/material_ui.dart';

enum ButtonLayout {
  row,
  column,
  grid,
}

class CustomButtonGroup extends StatelessWidget {
  // Buttons
  final List<Widget> buttons;

  // Layout settings
  final ButtonLayout layout;
  final int columns;
  final double spacing;
  final double? width;

  const CustomButtonGroup({
    super.key,
    required this.buttons,
    this.layout = ButtonLayout.grid,
    this.columns = 2,
    this.spacing = 12,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    Widget content;

    switch (layout) {
      case ButtonLayout.row:
        content = Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < buttons.length; i++) ...[
              if (i > 0) SizedBox(width: spacing),
              buttons[i],
            ],
          ],
        );
        break;

      case ButtonLayout.column:
        content = Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int i = 0; i < buttons.length; i++) ...[
              if (i > 0) SizedBox(height: spacing),
              buttons[i],
            ],
          ],
        );
        break;

      case ButtonLayout.grid:
        content = GridView.count(
          crossAxisCount: columns,
          mainAxisSpacing: spacing,
          crossAxisSpacing: spacing,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1,
          children: buttons,
        );
        break;
    }

    return SizedBox(
      width: width,
      child: content,
    );
  }
}
