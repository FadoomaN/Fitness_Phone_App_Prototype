
import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

class AnimatedImageButton extends StatefulWidget {
  final String name;
  final String imagePath;
  final VoidCallback onPressed;

  const AnimatedImageButton({
    super.key,
    required this.name,
    required this.imagePath,
    required this.onPressed,
  });

  @override
  State<AnimatedImageButton> createState() =>
      _AnimatedImageButtonState();
}

class _AnimatedImageButtonState extends State<AnimatedImageButton>
    with SingleTickerProviderStateMixin {

  static const String animationPath =
      'lib/assets/images/animation_images/';

  late final AnimationController _animation = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );

  bool _playing = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    precacheImage(AssetImage(widget.imagePath), context);

    precacheImage(
      AssetImage('${animationPath}${widget.name}_base.png'),
      context,
    );

    precacheImage(
      AssetImage('${animationPath}${widget.name}_icon.png'),
      context,
    );
  }

  Future<void> _onTap() async {
    if (_playing) return;

    setState(() => _playing = true);

    try {
      await _animation.forward(from: 0);

      if (!mounted) return;

      setState(() => _playing = false);

      widget.onPressed();
    } finally {
      if (mounted) {
        _animation.reset();
      }
    }
  }

  Widget _movingIcon(double progress) {
    final movement =
        math.sin(math.pi * Curves.easeInOut.transform(progress));

    double dy = 0;
    double scale = 1;
    double angle = 0;

    Alignment alignment = Alignment.center;

    switch (widget.name) {
      case 'training':
        dy = -12 * movement;
        angle = -0.035 * movement;
        break;

      case 'nutrition':
        scale = 1 + 0.09 * movement;
        break;

      case 'progress':
        scale = 1 + 0.10 * movement;
        alignment = Alignment.bottomCenter;
        break;

      case 'rewards':
        angle = 0.055 * movement;
        scale = 1 + 0.04 * movement;
        break;
    }

    return Transform.translate(
      offset: Offset(0, dy),
      child: Transform.rotate(
        angle: angle,
        child: Transform.scale(
          scale: scale,
          alignment: alignment,
          child: Image.asset(
            '${animationPath}${widget.name}_icon.png',
            fit: BoxFit.fill,
            gaplessPlayback: true,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.name,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _onTap,

        child: AspectRatio(
          aspectRatio: 1,

          child: _playing
              ? Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      '${animationPath}${widget.name}_base.png',
                      fit: BoxFit.fill,
                    ),

                    AnimatedBuilder(
                      animation: _animation,
                      builder: (_, __) =>
                          _movingIcon(_animation.value),
                    ),
                  ],
                )
              : Image.asset(
                  widget.imagePath,
                  fit: BoxFit.fill,
                ),
        ),
      ),
    );
  }
}
