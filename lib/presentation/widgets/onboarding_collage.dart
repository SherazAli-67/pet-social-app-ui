import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';
import 'package:pet_social_app_ui/core/asset_res.dart';

class OnboardingCollage extends StatelessWidget {
  const OnboardingCollage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth * NumberConstant.collageCardWidthFactor;
        final cardHeight = cardWidth / NumberConstant.collageCardAspect;
        return Stack(
          clipBehavior: .none,
          children: [
            Positioned(left: constraints.maxWidth * 0.04, top: constraints.maxHeight * 0.14, child: _buildPhotoCard(width: cardWidth, height: cardHeight, color: AppColors.primaryGreenColor, image: AssetRes.onboardingDachshund, imageAlignment: .bottomCenter,),),
            Positioned(right: constraints.maxWidth * 0.0, top: constraints.maxHeight * 0.0, child: Transform.rotate(angle: -0.44, child: _buildGlassCard(width: cardWidth, height: cardHeight,),),),
            Positioned(left: constraints.maxWidth * 0.04, bottom: -cardHeight * 0.18, child: _buildPhotoCard(width: cardWidth, height: cardHeight, color: AppColors.skyBlueColor, image: AssetRes.onboardingDogSunglasses, imageAlignment: .topCenter,),),
            Positioned(right: constraints.maxWidth * 0.05, bottom: -cardHeight * 0.02, child: _buildPhotoCard(width: cardWidth, height: cardHeight, image: AssetRes.onboardingCat, imageAlignment: .topCenter,),),
          ],
        );
      },
    );
  }

  Widget _buildPhotoCard({required double width, required double height, required String image, required Alignment imageAlignment, Color? color,}) {
    return Container(
      width: width,
      height: height,
      // decoration: BoxDecoration(color: color, borderRadius: .circular(NumberConstant.cardRadius),),
      // clipBehavior: .antiAlias,

      //image, fit.cover, alignment.imageAlignment
      child: const SizedBox()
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
          // decoration: BoxDecoration(color: AppColors.glassWhiteColor, borderRadius: .circular(NumberConstant.cardRadius),),
          // clipBehavior: .antiAlias,
          // child: Transform.rotate(angle: 0.16, child: Image.asset(AssetRes.onboardingHusky, fit: .cover,),),
        ),
      ),
    );
  }
}
