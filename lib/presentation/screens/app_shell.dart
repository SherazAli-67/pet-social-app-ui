import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';
import 'package:pet_social_app_ui/presentation/widgets/app_bottom_nav_bar.dart';

class AppShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const AppShell({super.key, required this.navigationShell,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: AppBottomNavBar(currentIndex: navigationShell.currentIndex, onTap: (index)=> navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex,),),
    );
  }
}
