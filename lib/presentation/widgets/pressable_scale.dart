import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';

class PressableScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onPressedChanged;

  const PressableScale({super.key, required this.child, this.onTap, this.onPressedChanged,});

  @override
  State<PressableScale> createState() => _PressableScaleState();
}

class _PressableScaleState extends State<PressableScale> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _curved;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: NumberConstant.animFast, reverseDuration: NumberConstant.animFast,);
    _curved = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic,);
    _scale = Tween<double>(begin: 1, end: NumberConstant.animPressScale,).animate(_curved);
  }

  @override
  void dispose() {
    _curved.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _setPressed(bool pressed) {
    widget.onPressedChanged?.call(pressed);
    if (MediaQuery.disableAnimationsOf(context)) return;
    if (pressed) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_)=> _setPressed(true),
      onTapUp: (_)=> _setPressed(false),
      onTapCancel: ()=> _setPressed(false),
      child: ScaleTransition(scale: _scale, child: widget.child,),
    );
  }
}
