import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class MenuIconAnimation extends StatelessWidget {
  final String name;
  final double progress;
  final Widget icon;

  const MenuIconAnimation({
    super.key,
    required this.name,
    required this.progress,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final pulse = math.sin(math.pi * progress);

    switch (name) {
      case 'training':
        final lift = math.sin(math.pi * 2 * progress).abs();
        return Transform.translate(
          offset: Offset(0, -14 * lift),
          child: Transform.rotate(
            angle: 0.025 * math.sin(math.pi * 2 * progress),
            child: icon,
          ),
        );
      case 'nutrition':
        return Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(painter: _NutritionIngredientsPainter(progress)),
            icon,
          ],
        );
      case 'progress':
        return CustomPaint(painter: _ProgressBarsPainter(progress));
      case 'rewards':
        return Transform.translate(
          offset: Offset(0, -10 * pulse),
          child: Transform.scale(scale: 1 + 0.1 * pulse, child: icon),
        );
      default:
        return icon;
    }
  }
}

class _NutritionIngredientsPainter extends CustomPainter {
  final double progress;

  const _NutritionIngredientsPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    // Scale these drawing coordinates to fit the 512-pixel source icon.
    canvas.save();
    canvas.scale(size.width / 512, size.height / 512);

    final bowlInterior = Path()
      ..moveTo(184, 203)
      ..lineTo(328, 203)
      ..lineTo(316, 231)
      ..quadraticBezierTo(311, 241, 297, 241)
      ..lineTo(215, 241)
      ..quadraticBezierTo(201, 241, 196, 231)
      ..close();
    canvas.clipPath(bowlInterior);

    const leafColors = [
      Color(0xFF6D9456),
      Color(0xFF91AA61),
      Color(0xFF496E45),
    ];
    final stirCycle = progress * math.pi * 2;

    for (var index = 0; index < leafColors.length; index++) {
      final angle = stirCycle + index * (math.pi * 2 / leafColors.length);
      final centerX = 256 + math.cos(angle) * 25;
      final centerY = 221 + math.sin(angle) * 5;

      canvas.save();
      canvas.translate(centerX, centerY);
      canvas.rotate(math.sin(angle) * 0.45);

      final leaf = Path()
        ..moveTo(-11, 0)
        ..quadraticBezierTo(-3, -9, 11, 0)
        ..quadraticBezierTo(3, 9, -11, 0)
        ..close();
      canvas.drawPath(leaf, Paint()..color = leafColors[index]);
      canvas.restore();
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_NutritionIngredientsPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _ProgressBarsPainter extends CustomPainter {
  final double progress;

  const _ProgressBarsPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    // Draw the bars in the same positions as the source icon, growing upward.
    canvas.save();
    canvas.scale(size.width / 512, size.height / 512);

    const bars = [
      (left: 179.0, height: 51.0, delay: 0.0),
      (left: 237.0, height: 81.0, delay: 0.12),
      (left: 295.0, height: 117.0, delay: 0.24),
    ];
    final paint = Paint()..color = const Color(0xFF344F38);

    for (final bar in bars) {
      final barProgress = ((progress - bar.delay) / 0.6)
          .clamp(0.0, 1.0)
          .toDouble();
      final height = bar.height * Curves.easeOutCubic.transform(barProgress);
      if (height == 0) continue;

      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(bar.left, 250 - height, 35, height),
        const Radius.circular(9),
      );
      canvas.drawRRect(rect, paint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_ProgressBarsPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
