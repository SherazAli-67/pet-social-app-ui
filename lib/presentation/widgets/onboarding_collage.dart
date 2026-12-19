import 'dart:math';
import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';
import 'package:pet_social_app_ui/core/asset_res.dart';

class OnboardingCollage extends StatefulWidget {
  final bool animate;

  const OnboardingCollage({super.key, this.animate = true,});

  @override
  State<OnboardingCollage> createState() => _OnboardingCollageState();
}

class _OnboardingCollageState extends State<OnboardingCollage> with TickerProviderStateMixin {
  late final AnimationController _entrance;
  late final AnimationController _float;

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(vsync: this, duration: NumberConstant.animCollage,);
    _float = AnimationController(vsync: this, duration: NumberConstant.animFloat,);
    _entrance.addStatusListener(_onEntranceDone);
    if (widget.animate) {
      _entrance.forward();
    } else {
      _entrance.value = 1;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!widget.animate || MediaQuery.disableAnimationsOf(context)) {
      _entrance.value = 1;
      _float.stop();
      _float.value = 0;
    }
  }

  void _onEntranceDone(AnimationStatus status) {
    if (status != .completed || !mounted || !widget.animate || MediaQuery.disableAnimationsOf(context)) {
      return;
    }
    _float.repeat(reverse: true);
  }

  @override
  void dispose() {
    _entrance.removeStatusListener(_onEntranceDone);
    _entrance.dispose();
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth * NumberConstant.collageCardWidthFactor;
        final cardHeight = cardWidth / NumberConstant.collageCardAspect;
        return Stack(
          clipBehavior: .none,
          children: [
            Positioned(left: constraints.maxWidth * 0.04, top: constraints.maxHeight * 0.14, child: _buildAnimatedCard(index: 0, child: _buildPhotoCard(width: cardWidth, height: cardHeight, color: AppColors.primaryGreenColor, image: AssetRes.onboardingDachshund, imageAlignment: .bottomCenter,),),),
            Positioned(right: constraints.maxWidth * 0.0, top: constraints.maxHeight * 0.0, child: _buildAnimatedCard(index: 1, angle: -0.44, child: _buildGlassCard(width: cardWidth, height: cardHeight,),),),
            Positioned(left: constraints.maxWidth * 0.04, bottom: -cardHeight * 0.18, child: _buildAnimatedCard(index: 2, child: _buildPhotoCard(width: cardWidth, height: cardHeight, color: AppColors.skyBlueColor, image: AssetRes.onboardingDogSunglasses, imageAlignment: .topCenter,),),),
            Positioned(right: constraints.maxWidth * 0.05, bottom: -cardHeight * 0.02, child: _buildAnimatedCard(index: 3, child: _buildPhotoCard(width: cardWidth, height: cardHeight, image: AssetRes.onboardingCat, imageAlignment: .topCenter,),),),
          ],
        );
      },
    );
  }

  Widget _buildAnimatedCard({required int index, required Widget child, double angle = 0,}) {
    if (!widget.animate) {
      return angle == 0 ? child : Transform.rotate(angle: angle, child: child,);
    }
    return AnimatedBuilder(
      animation: Listenable.merge([_entrance, _float]),
      builder: (context, child) {
        final start = (index * NumberConstant.animCollageStagger).clamp(0.0, 1.0);
        final end = (start + NumberConstant.animCollageSpan).clamp(0.0, 1.0);
        final t = Interval(start, end, curve: Curves.easeOutCubic,).transform(_entrance.value);
        final floatY = sin(_float.value * pi) * NumberConstant.animFloatOffset * (index.isEven ? 1 : -1);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * NumberConstant.animCollageOffset + floatY,),
            child: Transform.rotate(angle: angle, child: Transform.scale(scale: NumberConstant.animEntranceScale + (1 - NumberConstant.animEntranceScale) * t, child: child,),),
          ),
        );
      },
      child: child,
    );
  }

  Widget _buildPhotoCard({required double width, required double height, required String image, required Alignment imageAlignment, Color? color,}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: color, borderRadius: .circular(NumberConstant.cardRadius),),
      clipBehavior: .antiAlias,
      child: Image.asset(image, fit: .cover, alignment: imageAlignment),
    );
  }

  Widget _buildGlassCard({required double width, required double height,}) {
    return ClipRRect(
      borderRadius: .circular(NumberConstant.cardRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(color: AppColors.glassWhiteColor, borderRadius: .circular(NumberConstant.cardRadius),),
          clipBehavior: .antiAlias,
          child: Transform.rotate(angle: 0.16, child: Image.asset(AssetRes.onboardingHusky, fit: .cover,),),
        ),
      ),
    );
  }
}
