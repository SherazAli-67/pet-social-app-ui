import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';
import 'package:pet_social_app_ui/presentation/widgets/onboarding_view.dart';
import 'package:pet_social_app_ui/routing/router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: OnboardingView(onLearnMore: ()=> context.go(NamedRoutes.feed.routeName),),
    );
  }
}
