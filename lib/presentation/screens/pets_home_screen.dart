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
import 'package:pet_social_app_ui/presentation/widgets/onboarding_view.dart';
import 'package:pet_social_app_ui/presentation/widgets/user_avatar.dart';

class PetsHomeScreen extends StatelessWidget {
  const PetsHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Stack(
        children: [
          const Positioned.fill(child: _HomeBackdrop(),),
          Positioned.fill(
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: NumberConstant.homeBlurSigma, sigmaY: NumberConstant.homeBlurSigma),
                child: const ColoredBox(color: AppColors.overlayColor,),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: .fromLTRB(NumberConstant.horizontalPadding, NumberConstant.homeTopPadding, NumberConstant.horizontalPadding, 0),
              child: ListView(
                padding: .only(bottom: NumberConstant.homeListBottomPadding),
                children: [
                  Column(
                    crossAxisAlignment: .stretch,
                    spacing: NumberConstant.homeSectionGap,
                    children: [
                      _buildHeader(),
                      _buildPetsSection(),
                      _buildCareSection(),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      spacing: NumberConstant.homeHeaderGap,
      children: [
        Expanded(
          child: Row(
            spacing: NumberConstant.homeInnerGap,
            children: [
              UserAvatar(image: AppData.currentUser.avatar, size: NumberConstant.headerAvatarSize,),
              Expanded(child: Text(StringConst.welcomeBack, style: AppTextStyles.welcomeName,),),
            ],
          ),
        ),
        const CircleIconButton(icon: AssetRes.icBell,),
      ],
    );
  }

  Widget _buildPetsSection() {
    return Column(
      crossAxisAlignment: .start,
      spacing: NumberConstant.homeTitleGap,
      children: [
        Text(StringConst.yourPets, style: AppTextStyles.sectionTitle,),
        Row(
          spacing: NumberConstant.homeCardGap,
          children: [
            for (final pet in AppData.pets) Expanded(child: _buildPetCard(pet: pet,),),
          ],
        ),
      ],
    );
  }

  Widget _buildPetCard({required PetModel pet,}) {
    return Container(
      decoration: BoxDecoration(color: AppColors.chipFillColor, borderRadius: .circular(NumberConstant.homeCardRadius),),
      padding: .all(NumberConstant.cardPadding),
      clipBehavior: .antiAlias,
      child: Column(
        crossAxisAlignment: .start,
        spacing: NumberConstant.homeInnerGap,
        children: [
          ClipRRect(
            borderRadius: .circular(NumberConstant.homeImageRadius),
            child: ColoredBox(
              color: pet.imageBackground ?? AppColors.chipFillColor,
              child: Image.asset(pet.image, height: NumberConstant.petImageSize, width: NumberConstant.petImageSize, fit: pet.imageBackground == null ? .cover : .contain, alignment: pet.imageBackground == null ? .center : .bottomCenter,),
            ),
          ),
          Column(
            crossAxisAlignment: .start,
            spacing: NumberConstant.homeTextGap,
            children: [
              Text(pet.name, style: AppTextStyles.petName,),
              Opacity(opacity: 0.7, child: Text(pet.meta, style: AppTextStyles.petMeta,),),
              Column(
                crossAxisAlignment: .start,
                spacing: NumberConstant.homeProgressGap,
                children: [
                  ClipRRect(
                    borderRadius: .circular(NumberConstant.pillRadius),
                    child: SizedBox(
                      height: NumberConstant.progressHeight,
                      width: double.infinity,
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
      spacing: NumberConstant.homeTitleGap,
      children: [
        Row(
          spacing: NumberConstant.homeTextGap,
          children: [
            const Expanded(child: Text(StringConst.petCareNearby, style: AppTextStyles.sectionTitle,),),
            Opacity(opacity: 0.7, child: Text(StringConst.seeMore, style: AppTextStyles.seeMore,),),
          ],
        ),
        Column(
          spacing: NumberConstant.homeCardGap,
          children: [for (final care in AppData.nearbyCare) _buildCareCard(care: care,),],
        ),
      ],
    );
  }

  Widget _buildCareCard({required PetCareModel care,}) {
    return Container(
      decoration: BoxDecoration(color: AppColors.chipFillColor, borderRadius: .circular(NumberConstant.homeCardRadius),),
      padding: .all(NumberConstant.cardPadding),
      clipBehavior: .antiAlias,
      child: Row(
        spacing: NumberConstant.homeInnerGap,
        children: [
          ClipRRect(
            borderRadius: .circular(NumberConstant.homeImageRadius),
            child: Image.asset(care.image, height: NumberConstant.careImageSize, width: NumberConstant.careImageSize, fit: .cover,),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: NumberConstant.homeInnerGap,
              children: [
                Column(
                  crossAxisAlignment: .start,
                  spacing: NumberConstant.homeTextGap,
                  children: [
                    Text(care.name, style: AppTextStyles.careTitle,),
                    Row(
                      spacing: NumberConstant.homeMetaGap,
                      children: [
                        _buildMetaChip(icon: AssetRes.icLocation, label: care.distance,),
                        _buildMetaChip(icon: AssetRes.icStar, label: care.rating,),
                      ],
                    ),
                  ],
                ),
                Wrap(
                  spacing: NumberConstant.homeTextGap,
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
      decoration: BoxDecoration(color: AppColors.chipFillColor, borderRadius: .circular(NumberConstant.pillRadius), border: .all(color: AppColors.chipBorderColor, width: NumberConstant.tagBorderWidth,),),
      padding: .symmetric(horizontal: NumberConstant.tagHorizontalPadding, vertical: NumberConstant.tagVerticalPadding),
      child: Text(tag, style: AppTextStyles.careTag,),
    );
  }
}

class _HomeBackdrop extends StatelessWidget {
  const _HomeBackdrop();

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: NumberConstant.homeBackdropOpacity,
      child: const ColoredBox(
        color: AppColors.backgroundColor,
        child: IgnorePointer(child: OnboardingView(animate: false,),),
      ),
    );
  }
}
