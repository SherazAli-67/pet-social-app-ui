import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';

class AppTextStyles {
  static const _fontFamily = 'PlusJakartaSans';

  static const onboardingTitle = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: NumberConstant.onboardingTitleSize, height: 1.4, color: AppColors.whiteColor,);
  static const learnMore = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 18, height: 1.4, color: AppColors.whiteColor,);
  static const feedTitle = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 27, height: 1.5, color: AppColors.whiteColor,);
  static const storyLabel = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 13, height: 1.3, color: AppColors.mutedGreyColor,);
  static const composerHint = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 16, height: 1.4, color: AppColors.hintGreyColor,);
  static const postAuthor = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 16, height: 1.4, color: AppColors.whiteColor,);
  static const postCount = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, height: 1.4, color: AppColors.whiteColor,);
  static const postCaption = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, height: 1.4, color: AppColors.whiteColor,);
  static const postTime = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 13, height: 1.3, color: AppColors.timestampGreyColor,);
  static const welcomeName = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 16, height: 1.57, color: AppColors.whiteColor,);
  static const sectionTitle = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 20, height: 1.22, color: AppColors.whiteColor,);
  static const petName = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 18, height: 1.5, color: AppColors.whiteColor,);
  static const petMeta = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 13.5, height: 1.33, color: AppColors.whiteColor,);
  static const seeMore = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 13.5, height: 1.67, color: AppColors.primaryGreenColor, decoration: .underline, decorationColor: AppColors.primaryGreenColor,);
  static const careTitle = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 18, height: 1.5, color: AppColors.whiteColor,);
  static const careMeta = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 16, height: 1.43, color: AppColors.whiteColor,);
  static const careTag = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 16, height: 1.43, color: AppColors.whiteColor,);
  static const profileTitle = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 27, height: 1.5, color: AppColors.whiteColor,);
}
