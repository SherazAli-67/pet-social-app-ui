import 'package:go_router/go_router.dart';
import 'package:pet_social_app_ui/presentation/screens/app_shell.dart';
import 'package:pet_social_app_ui/presentation/screens/pets_home_screen.dart';
import 'package:pet_social_app_ui/presentation/screens/profile_screen.dart';
import 'package:pet_social_app_ui/presentation/screens/social_feed_screen.dart';
import 'package:pet_social_app_ui/presentation/screens/welcome_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: NamedRoutes.welcome.routeName,
  routes: [
    GoRoute(path: NamedRoutes.welcome.routeName, builder: (_, state) => const WelcomeScreen(),),
    StatefulShellRoute.indexedStack(
      builder: (_, state, navigationShell) => AppShell(navigationShell: navigationShell,),
      branches: [
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.home.routeName, builder: (_, state) => const PetsHomeScreen(),),],),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.feed.routeName, builder: (_, state) => const SocialFeedScreen(),),],),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.profile.routeName, builder: (_, state) => const ProfileScreen(),),],),
      ],
    ),
  ],
);

enum NamedRoutes {
  welcome('/welcome'),
  home('/home'),
  feed('/feed'),
  profile('/profile');

  final String routeName;
  const NamedRoutes(this.routeName);
}
