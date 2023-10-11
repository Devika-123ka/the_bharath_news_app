import 'package:go_router/go_router.dart';
import 'package:the_bharat_news_app/view/feed_screen/feed_screen.dart';
import 'package:the_bharat_news_app/view/onboarding_screen/onboarding_screen.dart';
import 'package:the_bharat_news_app/view/onboarding_screen/pre_login_screen.dart';
import 'package:the_bharat_news_app/view/select_districts/select_districts.dart';

import 'common/constants/route_constant.dart';
import 'view/dash_board/bottom_navigation_bar/bottom_navigation_bar_screen.dart';
import 'view/dash_board/feed_screen/success.dart';
import 'view/dash_board/like_share/feed_screen.dart';
import 'view/login_screen/login_screen.dart';
import 'view/otp_screen/otp_screen.dart';
import 'view/profile_screen/profile_screen.dart';
import 'view/sample/sample_screen.dart';
import 'view/select_category/select_category.dart';
import 'view/select_languages/select_languages.dart';
import 'view/splash/splash_screen.dart';

class Routes {
  static GoRouter router =
      GoRouter(initialLocation: RouteList.splash, routes: <GoRoute>[
    GoRoute(
      path: RouteList.splash,
      name: RouteList.splash,
      builder: (contex, state) => SplashScreen(),
    ),
    GoRoute(
      path: RouteList.signup,
      name: RouteList.signup,
      builder: (context, state) => SampleScreen(),
    ),
    GoRoute(
      path: RouteList.feedScreen,
      name: RouteList.feedScreen,
      builder: (context, state) => LikeAndShareButton(),
    ),
    GoRoute(
      path: RouteList.accountsuccess,
      name: RouteList.accountsuccess,
      builder: (context, state) => SuccessFull(),
    ),
    GoRoute(
      path: RouteList.homeScreen,
      name: RouteList.homeScreen,
      builder: (context, state) => BottomNavigationHome(),
    ),
    GoRoute(
      path: RouteList.onboardingScreen,
      name: RouteList.onboardingScreen,
      builder: (context, state) => OnBoardingScreen(),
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
    GoRoute(
      path: RouteList.preLoginScreen,
      name: RouteList.preLoginScreen,
      builder: (context, state) => PreLoginScreen(),
    ),
    GoRoute(
      path: RouteList.selectDistricts,
      name: RouteList.selectDistricts,
      builder: (context, state) => SelectDistrictsScreen(),
    ),
    GoRoute(
      path: RouteList.selectCategory,
      name: RouteList.selectCategory,
      builder: (context, state) => SelectedCategory(),
    ),
    GoRoute(
      path: RouteList.feedScreens,
      name: RouteList.feedScreens,
      builder: (context, state) => FeedScreen(),
    ),
  ]);
}
