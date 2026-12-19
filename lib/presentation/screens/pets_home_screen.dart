import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';

class PetsHomeScreen extends StatelessWidget {
  const PetsHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(backgroundColor: AppColors.backgroundColor, body: SizedBox.expand(),);
  }
}
