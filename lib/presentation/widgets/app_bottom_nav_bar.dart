import 'dart:ui';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';
import 'package:pet_social_app_ui/core/asset_res.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({super.key, required this.currentIndex, required this.onTap,});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: .only(bottom: NumberConstant.navBottomGap),
        child: Align(
          alignment: .bottomCenter,
          heightFactor: 1,
          child: ClipRRect(
            borderRadius: .circular(NumberConstant.pillRadius),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 9, sigmaY: 9),
              child: Container(
                decoration: BoxDecoration(color: AppColors.navBarColor, borderRadius: .circular(NumberConstant.pillRadius), border: .all(color: AppColors.navBorderColor, width: 1.1,),),
                padding: .symmetric(horizontal: 14, vertical: 9),
                child: Row(
                  mainAxisSize: .min,
                  spacing: 36,
                  children: [
                    _buildNavItem(index: 0, child: SvgPicture.asset(currentIndex == 0 ? AssetRes.icHome : AssetRes.icHomeFeed,), selected: currentIndex == 0,),
                    _buildNavItem(index: 1, child: SvgPicture.asset(currentIndex == 1 ? AssetRes.icCompassFeed : AssetRes.icCompass,), selected: currentIndex == 1,),
                    _buildNavItem(index: 2, child: _buildProfileIcon(), selected: false,),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required int index, required Widget child, required bool selected,}) {
    return GestureDetector(
      onTap: ()=> onTap(index),
      child: Container(
        decoration: BoxDecoration(color: selected ? AppColors.whiteColor : Colors.transparent, shape: .circle,),
        padding: .all(NumberConstant.navIconPadding),
        child: child,
      ),
    );
  }

  Widget _buildProfileIcon() {
    return Column(
      mainAxisSize: .min,
      spacing: 1,
      children: [
        SvgPicture.asset(AssetRes.icProfileHead,),
        SvgPicture.asset(AssetRes.icProfileBody,),
      ],
    );
  }
}
