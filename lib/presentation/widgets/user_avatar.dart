import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';

class UserAvatar extends StatelessWidget {
  final String image;
  final double size;
  final Color? borderColor;
  final double borderWidth;
  final Color? backgroundColor;

  const UserAvatar({super.key, required this.image, required this.size, this.borderColor, this.borderWidth = 0, this.backgroundColor,});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(shape: .circle, color: backgroundColor ?? AppColors.whiteColor, border: borderColor == null ? null : .all(color: borderColor!, width: borderWidth,),),
      padding: .all(borderWidth > 0 ? 3 : 0),

      //image, height,width: size, fit.cover
      child: ClipOval(child: Image.asset(image, height: size, width: size, fit: .cover,)),
    );
  }
}
