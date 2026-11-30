import 'package:material_ui/material_ui.dart';

/// Intentional motion — presence and hierarchy, not noise.
abstract final class SillageMotion {
  static const Duration instant = Duration(milliseconds: 120);
  static const Duration short = Duration(milliseconds: 220);
  static const Duration medium = Duration(milliseconds: 380);
  static const Duration long = Duration(milliseconds: 560);

  static const Curve enter = Curves.easeOutCubic;
  static const Curve exit = Curves.easeInCubic;
  static const Curve emphasized = Curves.easeOutQuint;

  static PageRouteBuilder<T> fadeSlideRoute<T>({
    required Widget page,
    Offset begin = const Offset(0, 0.04),
  }) {
    return PageRouteBuilder<T>(
      transitionDuration: medium,
      reverseTransitionDuration: short,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(parent: animation, curve: enter);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(begin: begin, end: Offset.zero).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}

/// Soft staggered entrance for onboarding / empty states.
class SillageFadeIn extends StatefulWidget {
  const SillageFadeIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = SillageMotion.medium,
    this.offset = const Offset(0, 16),
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset offset;

  @override
  State<SillageFadeIn> createState() => _SillageFadeInState();
}

class _SillageFadeInState extends State<SillageFadeIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _opacity = CurvedAnimation(parent: _controller, curve: SillageMotion.enter);
    _slide = Tween<Offset>(begin: widget.offset, end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: SillageMotion.emphasized),
    );
    Future<void>.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: AnimatedBuilder(
        animation: _slide,
        builder: (context, child) {
          return Transform.translate(offset: _slide.value, child: child);
        },
        child: widget.child,
      ),
    );
  }
}
