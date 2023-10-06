import 'package:go_router/go_router.dart';
import 'package:the_bharat_news_app/view/otp_screen/otp_screen.dart';

import 'common/constants/route_constant.dart';
import 'view/sample/sample_screen.dart';
import 'view/select_languages/select_languages.dart';
import 'view/splash/splash_screen.dart';

class Routes {
  static GoRouter router =
      GoRouter(initialLocation: RouteList.splash, routes: <GoRoute>[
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
      path: RouteList.otpScreen,
      name: RouteList.otpScreen,
      builder: (context, state) => OTPScreen(),
    ),
    GoRoute(
      path: RouteList.selectlanguagesScreen,
      name: RouteList.selectlanguagesScreen,
      builder: (context, state) => SelectlanguagesScreen(),
    ),
  ]);
}
