import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/core/asset_res.dart';

class DotsIconButton extends StatelessWidget {
  final VoidCallback? onTap;

  const DotsIconButton({super.key, this.onTap,});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: SvgPicture.asset(AssetRes.icDotsVertical,),);
  }
}
