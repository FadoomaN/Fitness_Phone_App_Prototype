import 'package:material_ui/material_ui.dart';

import 'menu_icon_animation.dart';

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
  State<AnimatedImageButton> createState() => _AnimatedImageButtonState();
}

class _AnimatedImageButtonState extends State<AnimatedImageButton>
    with SingleTickerProviderStateMixin {
  static const String animationPath = 'lib/assets/images/animation_images/';
  static const BorderRadius _buttonBorderRadius = BorderRadius.all(
    Radius.circular(20),
  );

  late final AnimationController _animation = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
  );

  bool _playing = false;
  String? _precacheKey;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _precacheAssets();
  }

  @override
  void didUpdateWidget(covariant AnimatedImageButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    _precacheAssets();
  }

  void _precacheAssets() {
    final key = '${widget.name}:${widget.imagePath}';
    if (_precacheKey == key) return;

    _precacheKey = key;
    for (final path in [
      widget.imagePath,
      '$animationPath${widget.name}_base.png',
      '$animationPath${widget.name}_icon.png',
    ]) {
      precacheImage(AssetImage(path), context);
    }
  }

  Future<void> _onTap() async {
    if (_playing) return;

    if (MediaQuery.of(context).disableAnimations) {
      widget.onPressed();
      return;
    }

    setState(() => _playing = true);

    try {
      await _animation.forward(from: 0);

      if (!mounted) return;

      widget.onPressed();
    } finally {
      if (mounted) {
        _animation.reset();
        setState(() => _playing = false);
      }
    }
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
      child: AspectRatio(
        aspectRatio: 1,
        child: ClipRRect(
          borderRadius: _buttonBorderRadius,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _onTap,
              borderRadius: _buttonBorderRadius,
              child: _playing
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          '$animationPath${widget.name}_base.png',
                          fit: BoxFit.fill,
                        ),
                        AnimatedBuilder(
                          animation: _animation,
                          child: Image.asset(
                            '$animationPath${widget.name}_icon.png',
                            fit: BoxFit.fill,
                            gaplessPlayback: true,
                          ),
                          builder: (_, icon) => MenuIconAnimation(
                            name: widget.name,
                            progress: _animation.value,
                            icon: icon!,
                          ),
                        ),
                      ],
                    )
                  : Image.asset(widget.imagePath, fit: BoxFit.fill),
            ),
          ),
        ),
      ),
    );
  }
}
