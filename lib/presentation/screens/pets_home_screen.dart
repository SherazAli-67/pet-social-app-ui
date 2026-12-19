import 'dart:ui';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';
import 'package:pet_social_app_ui/constants/string_const.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';
import 'package:pet_social_app_ui/core/app_data.dart';
import 'package:pet_social_app_ui/core/app_textstyles.dart';
import 'package:pet_social_app_ui/core/asset_res.dart';
import 'package:pet_social_app_ui/core/models/pet_care_model.dart';
import 'package:pet_social_app_ui/core/models/pet_model.dart';
import 'package:pet_social_app_ui/presentation/widgets/circle_icon_button.dart';
import 'package:pet_social_app_ui/presentation/widgets/dots_icon_button.dart';
import 'package:pet_social_app_ui/presentation/widgets/onboarding_collage.dart';
import 'package:pet_social_app_ui/presentation/widgets/user_avatar.dart';

class PetsHomeScreen extends StatelessWidget {
  const PetsHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Stack(
        children: [
          const Positioned.fill(child: Opacity(opacity: 0.35, child: OnboardingCollage(),),),
          Positioned.fill(child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40), child: const ColoredBox(color: AppColors.overlayColor,),),),
          Positioned(left: -40, bottom: 180, child: _buildGlow(AppColors.homeGlowColor),),
          Positioned(right: -20, bottom: 80, child: _buildGlow(AppColors.chipFillColor),),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: .fromLTRB(NumberConstant.horizontalPadding, 12, NumberConstant.horizontalPadding, 0),
              child: Column(
                spacing: NumberConstant.sectionGap,
                children: [
                  _buildHeader(),
                  _buildPetsSection(),
                  Expanded(child: _buildCareSection(),),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlow(Color color) {
    return Container(
      height: 180,
      width: 180,
      decoration: BoxDecoration(shape: .circle, color: color,),
    );
  }

  Widget _buildHeader() {
    return Row(
      spacing: NumberConstant.itemGap,
      children: [
        UserAvatar(image: AppData.currentUser.avatar, size: NumberConstant.headerAvatarSize,),
        Expanded(child: Text(StringConst.welcomeBack, style: AppTextStyles.welcomeName,),),
        const CircleIconButton(icon: AssetRes.icBell,),
      ],
    );
  }

  Widget _buildPetsSection() {
    return Column(
      crossAxisAlignment: .start,
      spacing: NumberConstant.itemGap,
      children: [
        Text(StringConst.yourPets, style: AppTextStyles.sectionTitle,),
        Row(
          spacing: NumberConstant.itemGap,
          children: [
            for (final pet in AppData.pets) Expanded(child: _buildPetCard(pet: pet,),),
          ],
        ),
      ],
    );
  }

  Widget _buildPetCard({required PetModel pet,}) {
    return Container(
      decoration: BoxDecoration(color: AppColors.chipFillColor, borderRadius: .circular(NumberConstant.petCardRadius),),
      padding: .all(NumberConstant.cardPadding),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 12,
        children: [
          Container(
            decoration: BoxDecoration(color: pet.imageBackground, borderRadius: .circular(NumberConstant.imageRadius),),
            clipBehavior: .antiAlias,
            child: Image.asset(pet.image, height: NumberConstant.petImageSize, width: NumberConstant.petImageSize, fit: .cover,),
          ),
          Column(
            crossAxisAlignment: .start,
            spacing: NumberConstant.smallGap,
            children: [
              Text(pet.name, style: AppTextStyles.petName,),
              Opacity(opacity: 0.7, child: Text(pet.meta, style: AppTextStyles.petMeta,),),
              Column(
                crossAxisAlignment: .start,
                spacing: NumberConstant.tinyGap,
                children: [
                  ClipRRect(
                    borderRadius: .circular(NumberConstant.pillRadius),
                    child: SizedBox(
                      height: NumberConstant.progressHeight,
                      child: Stack(
                        children: [
                          const ColoredBox(color: AppColors.progressTrackColor, child: SizedBox.expand(),),
                          FractionallySizedBox(widthFactor: pet.progress, child: const ColoredBox(color: AppColors.primaryGreenColor, child: SizedBox.expand(),),),
                        ],
                      ),
                    ),
                  ),
                  Opacity(opacity: 0.5, child: Text(pet.progressLabel, style: AppTextStyles.petMeta,),),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCareSection() {
    return Column(
      spacing: NumberConstant.itemGap,
      children: [
        Row(
          children: [
            const Expanded(child: Text(StringConst.petCareNearby, style: AppTextStyles.sectionTitle,),),
            Text(StringConst.seeMore, style: AppTextStyles.seeMore,),
          ],
        ),
        Expanded(
          child: ListView.builder(
            padding: .only(bottom: 110),
            itemCount: AppData.nearbyCare.length,
            itemBuilder: (_, index) => Padding(padding: .only(bottom: index == AppData.nearbyCare.length - 1 ? 0 : NumberConstant.itemGap), child: _buildCareCard(care: AppData.nearbyCare[index],),),
          ),
        ),
      ],
    );
  }

  Widget _buildCareCard({required PetCareModel care,}) {
    return Container(
      decoration: BoxDecoration(color: AppColors.chipFillColor, borderRadius: .circular(NumberConstant.petCardRadius),),
      padding: .all(NumberConstant.cardPadding),
      child: Row(
        spacing: 12,
        children: [
          ClipRRect(
            borderRadius: .circular(NumberConstant.imageRadius),
            child: Image.asset(care.image, height: NumberConstant.careImageSize, width: NumberConstant.careImageSize, fit: .cover,),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: 12,
              children: [
                Column(
                  crossAxisAlignment: .start,
                  spacing: NumberConstant.smallGap,
                  children: [
                    Text(care.name, style: AppTextStyles.careTitle,),
                    Row(
                      spacing: NumberConstant.itemGap,
                      children: [
                        _buildMetaChip(icon: AssetRes.icLocation, label: care.distance,),
                        _buildMetaChip(icon: AssetRes.icStar, label: care.rating,),
                      ],
                    ),
                  ],
                ),
                Wrap(
                  spacing: NumberConstant.smallGap,
                  runSpacing: NumberConstant.smallGap,
                  children: [for (final tag in care.tags) _buildTag(tag),],
                ),
              ],
            ),
          ),
          const DotsIconButton(),
        ],
      ),
    );
  }

  Widget _buildMetaChip({required String icon, required String label,}) {
    return Opacity(
      opacity: 0.7,
      child: Row(
        spacing: NumberConstant.tinyGap,
        children: [
          SvgPicture.asset(icon,),
          Text(label, style: AppTextStyles.careMeta,),
        ],
      ),
    );
  }

  Widget _buildTag(String tag) {
    return Container(
      decoration: BoxDecoration(color: AppColors.chipFillColor, borderRadius: .circular(NumberConstant.pillRadius), border: .all(color: AppColors.chipBorderColor,),),
      padding: .symmetric(horizontal: 10, vertical: 4),
      child: Text(tag, style: AppTextStyles.careTag,),
    );
  }
}
