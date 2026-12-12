
import 'package:material_ui/material_ui.dart';

class CustomButton extends StatefulWidget {
  // Content
  final String text;
  final IconData? icon;
  final VoidCallback? onPressed;

  // Colors
  final Color backgroundColor;
  final Color textColor;
  final Color? iconColor;

  // Design
  final double? width;
  final double? height;
  final double borderRadius;
  final double fontSize;

  // Animation
  final bool pressAnimation;
  final double pressScale;
  final int animationDuration;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,

    // Default colors
    this.backgroundColor = Colors.orange,
    this.textColor = Colors.white,
    this.iconColor,

    // Default design
    this.width,
    this.height,
    this.borderRadius = 12,
    this.fontSize = 16,

    // Default animation
    this.pressAnimation = true,
    this.pressScale = 0.95,
    this.animationDuration = 150,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool isPressed = false;

  void updatePressed(bool pressed) {
    setState(() {
      isPressed = pressed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.onPressed == null
          ? null
          : (_) => updatePressed(true),
      onTapUp: (_) => updatePressed(false),
      onTapCancel: () => updatePressed(false),

      child: AnimatedScale(
        scale: widget.pressAnimation && isPressed
            ? widget.pressScale
            : 1.0,
        duration: Duration(milliseconds: widget.animationDuration),

        child: SizedBox(
          width: widget.width,
          height: widget.height,

          child: ElevatedButton(
            onPressed: widget.onPressed,

            style: ElevatedButton.styleFrom(
              backgroundColor: widget.backgroundColor,
              foregroundColor: widget.textColor,
              padding: const EdgeInsets.all(12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  widget.borderRadius,
                ),
              ),
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.icon != null) ...[
                  Icon(
                    widget.icon,
                    color: widget.iconColor ?? widget.textColor,
                    size: 24,
                  ),
                  const SizedBox(height: 4),
                ],

                Text(
                  widget.text,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: widget.fontSize,
                    color: widget.textColor,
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
