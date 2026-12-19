import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';

class CircleIconButton extends StatelessWidget {
  final String icon;
  final VoidCallback? onTap;
  final Color backgroundColor;
  final Color? iconColor;
  final double padding;

  const CircleIconButton({super.key, required this.icon, this.onTap, this.backgroundColor = AppColors.chipFillColor, this.iconColor, this.padding = NumberConstant.iconButtonPadding,});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: backgroundColor, shape: .circle,),
        padding: .all(padding),
        child: SvgPicture.asset(icon, colorFilter: iconColor == null ? null : .mode(iconColor!, .srcIn),),
      ),
    );
  }
}
