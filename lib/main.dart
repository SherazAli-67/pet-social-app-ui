import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/string_const.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';
import 'package:pet_social_app_ui/routing/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: StringConst.appTitle,
      theme: ThemeData(brightness: .dark, scaffoldBackgroundColor: AppColors.backgroundColor, fontFamily: 'PlusJakartaSans',),
      routerConfig: router,
      builder: (ctx, child) => child!,
    );
  }
}
