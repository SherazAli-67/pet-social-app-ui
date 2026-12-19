import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';
import 'package:pet_social_app_ui/constants/string_const.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';
import 'package:pet_social_app_ui/core/app_textstyles.dart';
import 'package:pet_social_app_ui/core/asset_res.dart';
import 'package:pet_social_app_ui/presentation/widgets/circle_icon_button.dart';
import 'package:pet_social_app_ui/presentation/widgets/onboarding_collage.dart';
import 'package:pet_social_app_ui/routing/router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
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
                  _buildHeadline(),
                  _buildLearnMoreButton(context),
                ],
              ),
            ),
            const Expanded(child: OnboardingCollage(),),
          ],
        ),
      ),
    );
  }

  Widget _buildHeadline() {
    return Text.rich(
      TextSpan(
        style: AppTextStyles.onboardingTitle,
        children: [
          const TextSpan(text: '${StringConst.connectWith} '),
          WidgetSpan(alignment: .middle, child: _buildTitlePill(),),
          const TextSpan(text: ' ${StringConst.petLovers}\n${StringConst.everywhere}'),
        ],
      ),
    );
  }

  Widget _buildTitlePill() {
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
          Positioned(top: -10, child: Image.asset(AssetRes.onboardingPillDog, height: 64, width: 54, fit: .contain,),),
        ],
      ),
    );
  }

  Widget _buildLearnMoreButton(BuildContext context) {
    return GestureDetector(
      onTap: ()=> context.go(NamedRoutes.home.routeName),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: .circular(NumberConstant.pillRadius),
          gradient: const LinearGradient(colors: [AppColors.primaryGreenColor, AppColors.ctaOrangeColor],),
        ),
        padding: .all(NumberConstant.learnMoreBorder),
        child: Container(
          decoration: BoxDecoration(color: AppColors.learnMoreFillColor, borderRadius: .circular(NumberConstant.pillRadius),),
          padding: .fromLTRB(28, 8, 10, 8),
          child: Row(
            mainAxisSize: .min,
            spacing: NumberConstant.smallGap,
            children: [
              Text(StringConst.learnMore, style: AppTextStyles.learnMore,),
              CircleIconButton(icon: AssetRes.icArrowRight, backgroundColor: AppColors.whiteColor, padding: 8,),
            ],
          ),
        ),
      ),
    );
  }
}
