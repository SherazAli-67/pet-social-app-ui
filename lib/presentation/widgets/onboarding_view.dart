import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';
import 'package:pet_social_app_ui/constants/string_const.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';
import 'package:pet_social_app_ui/core/app_textstyles.dart';
import 'package:pet_social_app_ui/core/asset_res.dart';
import 'package:pet_social_app_ui/presentation/widgets/circle_icon_button.dart';
import 'package:pet_social_app_ui/presentation/widgets/fade_slide_in.dart';
import 'package:pet_social_app_ui/presentation/widgets/onboarding_collage.dart';
import 'package:pet_social_app_ui/presentation/widgets/pressable_scale.dart';

class OnboardingView extends StatelessWidget {
  final VoidCallback? onLearnMore;
  final bool animate;

  const OnboardingView({super.key, this.onLearnMore, this.animate = true,});

  @override
  Widget build(BuildContext context) {
    final headline = _buildHeadline();
    final button = _LearnMoreButton(onTap: onLearnMore, animate: animate,);
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Padding(
            padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 0),
            child: Column(
              crossAxisAlignment: .start,
              spacing: NumberConstant.sectionGap,
              children: [
                animate ? FadeSlideIn(child: headline,) : headline,
                animate ? FadeSlideIn(delay: NumberConstant.animStagger * 2, duration: NumberConstant.animMedium, child: button,) : button,
              ],
            ),
          ),
          Expanded(child: OnboardingCollage(animate: animate,),),
        ],
      ),
    );
  }

  Widget _buildHeadline() {
    return Text.rich(
      TextSpan(
        style: AppTextStyles.onboardingTitle,
        children: [
          const TextSpan(text: '${StringConst.connectWith} '),
          WidgetSpan(alignment: .middle, child: _TitlePill(animate: animate,),),
          const TextSpan(text: ' ${StringConst.petLovers}\n${StringConst.everywhere}'),
        ],
      ),
    );
  }
}

class _TitlePill extends StatefulWidget {
  final bool animate;

  const _TitlePill({required this.animate,});

  @override
  State<_TitlePill> createState() => _TitlePillState();
}

class _TitlePillState extends State<_TitlePill> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _curved;
  late final Animation<double> _scale;
  late final Animation<double> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: NumberConstant.animSlow,);
    _curved = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic,);
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: NumberConstant.animPillScale, end: NumberConstant.animPillOvershoot,), weight: 62,),
      TweenSequenceItem(tween: Tween<double>(begin: NumberConstant.animPillOvershoot, end: 1,), weight: 38,),
    ],).animate(_curved);
    _offset = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: NumberConstant.animPillDrop, end: -NumberConstant.animPillLift,), weight: 62,),
      TweenSequenceItem(tween: Tween<double>(begin: -NumberConstant.animPillLift, end: 0,), weight: 38,),
    ],).animate(_curved);
    if (widget.animate) {
      Future<void>.delayed(NumberConstant.animStagger * 2, () { if (mounted && _controller.value < 1) _controller.forward(); });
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
    _curved.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      width: 92,
      child: Stack(
        clipBehavior: .none,
        alignment: .center,
        children: [
          Container(
            height: 44,
            width: 92,
            decoration: BoxDecoration(color: AppColors.accentBlueColor, borderRadius: .circular(NumberConstant.pillRadius),),
            clipBehavior: .antiAlias,
            child: Image.asset(AssetRes.onboardingPillBg, fit: .cover,),
          ),
          Positioned(
            top: -10,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) => Transform.translate(offset: Offset(0, widget.animate ? _offset.value : 0,), child: Transform.scale(scale: widget.animate ? _scale.value : 1, child: child,),),
              child: Image.asset(AssetRes.onboardingPillDog, height: 64, width: 54, fit: .contain,),
            ),
          ),
        ],
      ),
    );
  }
}

class _LearnMoreButton extends StatefulWidget {
  final VoidCallback? onTap;
  final bool animate;

  const _LearnMoreButton({this.onTap, required this.animate,});

  @override
  State<_LearnMoreButton> createState() => _LearnMoreButtonState();
}

class _LearnMoreButtonState extends State<_LearnMoreButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final button = Container(
      decoration: BoxDecoration(
        borderRadius: .circular(NumberConstant.pillRadius),
        gradient: const LinearGradient(colors: [AppColors.primaryGreenColor, AppColors.ctaOrangeColor],),
      ),
      padding: .all(NumberConstant.learnMoreBorder),
      child: Container(
        decoration: BoxDecoration(color: AppColors.learnMoreInnerColor, borderRadius: .circular(NumberConstant.pillRadius),),
        padding: .fromLTRB(28, 8, 10, 8),
        child: Row(
          mainAxisSize: .min,
          spacing: NumberConstant.smallGap,
          children: [
            Text(StringConst.learnMore, style: AppTextStyles.learnMore,),
            AnimatedSlide(
              offset: _pressed && widget.animate ? const Offset(NumberConstant.animArrowNudge, 0) : Offset.zero,
              duration: NumberConstant.animFast,
              curve: Curves.easeOutCubic,
              child: const CircleIconButton(icon: AssetRes.icArrowRight, backgroundColor: AppColors.whiteColor, padding: 8,),
            ),
          ],
        ),
      ),
    );
    if (!widget.animate) {
      return GestureDetector(onTap: widget.onTap, child: button,);
    }
    return PressableScale(onTap: widget.onTap, onPressedChanged: (pressed)=> setState(()=> _pressed = pressed), child: button,);
  }
}
