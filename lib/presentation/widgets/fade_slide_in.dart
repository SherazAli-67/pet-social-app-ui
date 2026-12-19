import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';

class FadeSlideIn extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset beginOffset;
  final double beginScale;
  final bool animate;

  const FadeSlideIn({super.key, required this.child, this.delay = Duration.zero, this.duration = NumberConstant.animSlow, this.beginOffset = const Offset(0, NumberConstant.animEntranceOffset), this.beginScale = 1, this.animate = true,});

  @override
  State<FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<FadeSlideIn> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _progress;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.delay + widget.duration,);
    final start = (widget.delay + widget.duration).inMilliseconds == 0 ? 0.0 : widget.delay.inMilliseconds / (widget.delay + widget.duration).inMilliseconds;
    _progress = CurvedAnimation(parent: _controller, curve: Interval(start, 1, curve: Curves.easeOutCubic,),);
    if (widget.animate) {
      _controller.forward();
    } else {
      _controller.value = 1;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!widget.animate || MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    }
  }

  @override
  void dispose() {
    _progress.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _progress,
      builder: (context, child) {
        final t = _progress.value;
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(widget.beginOffset.dx * (1 - t), widget.beginOffset.dy * (1 - t),),
            child: Transform.scale(scale: widget.beginScale + (1 - widget.beginScale) * t, child: child,),
          ),
        );
      },
      child: widget.child,
    );
  }
}
