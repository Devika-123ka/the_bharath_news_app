import 'package:go_router/go_router.dart';
import 'package:the_bharat_news_app/view/login_screen/login_screen.dart';
import 'package:the_bharat_news_app/view/onboarding_screen/onboarding_screen.dart';
import 'package:the_bharat_news_app/view/profile_screen/profile_screen.dart';

import 'common/constants/route_constant.dart';
import 'view/sample/sample_screen.dart';
import 'view/splash/splash_screen.dart';

class Routes {
  static GoRouter router = GoRouter(initialLocation: RouteList.profileScreen, routes: <GoRoute>[
    GoRoute(
      path: RouteList.splash,
      name: RouteList.splash,
      builder: (context, state) => SplashScreen(),
    ),
    GoRoute(
      path: RouteList.signup,
      name: RouteList.signup,
      builder: (context, state) => SampleScreen(),
      
    ),
    GoRoute(
      path: RouteList.onboardingScreen,
      name: RouteList.onboardingScreen,
      builder: (context, state) => OnBoardingScreen(),
    ),
     GoRoute(
      path: RouteList.loginScreen,
      name: RouteList.loginScreen,
      builder: (context, state) => LoginScreen(),
    ),
     GoRoute(
      path: RouteList.profileScreen,
      name: RouteList.profileScreen,
      builder: (context, state) => ProfileScreen(),
    ),
  ]);
}
