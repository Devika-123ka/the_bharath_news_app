import 'package:go_router/go_router.dart';
import 'view/dash_board/add_feed/all_notification/created_feed_screen.dart';
import 'view/dash_board/add_feed/all_notification/feed_and_polls_screen.dart';
import 'view/dash_board/add_feed/all_notification/feed_creating_screen.dart';
import 'view/dash_board/add_feed/all_notification/poll_creating_screen.dart';
import 'view/dash_board/add_feed/create_feed_login_screen.dart';
import 'view/dash_board/add_feed/feed_creating_process/create_step1.dart';
import 'view/dash_board/add_feed/feed_creating_process/create_step2.dart';
import 'view/dash_board/add_feed/feed_creating_process/create_step3_screen.dart';
import 'view/dash_board/add_feed/kyc_screen.dart';
import 'view/dash_board/feed_screen/feed_screen.dart';
import 'view/dash_board/profile/profile_screen.dart';
import 'view/onboarding_screen/onboarding_screen.dart';
import 'view/onboarding_screen/pre_login_screen.dart';
import 'view/select_districts/select_districts.dart';
import 'common/constants/route_constant.dart';
import 'view/dash_board/bottom_navigation_bar/bottom_navigation_bar_screen.dart';
import 'view/dash_board/like_share/feed_screen.dart';
import 'view/login_screen/login_screen.dart';
import 'view/otp_screen/otp_screen.dart';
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
      path: RouteList.feedScreen,
      name: RouteList.feedScreen,
      builder: (context, state) => LikeAndShareButton(),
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
    GoRoute(
      path: RouteList.kycScreen,
      name: RouteList.kycScreen,
      builder: (context, state) => KycScreen(),
    ),
    GoRoute(
      path: RouteList.creatingFeedLoginScreen,
      name: RouteList.creatingFeedLoginScreen,
      builder: (context, state) => CreatingFeedLoginScreen(),
    ),
    GoRoute(
      path: RouteList.feedCreatingScreen,
      name: RouteList.feedCreatingScreen,
      builder: (context, state) => FeedCreatingScreen(),
    ),
    GoRoute(
      path: RouteList.createdFeed,
      name: RouteList.createdFeed,
      builder: (context, state) => CreatedFeed(),
    ),
    GoRoute(
      path: RouteList.createdPoll,
      name: RouteList.createdPoll,
      builder: (context, state) => CreatedPoll(),
    ),
    GoRoute(
      path: RouteList.feedStepTwo,
      name: RouteList.feedStepTwo,
      builder: (context, state) => FeedStepTwo(),
    ),
    GoRoute(
      path: RouteList.feedStepThree,
      name: RouteList.feedStepThree,
      builder: (context, state) => FeedStepThree(),
    ),
    GoRoute(
      path: RouteList.feedStepOne,
      name: RouteList.feedStepOne,
      builder: (context, state) => FeedStepOne(),
    ),
    GoRoute(
      path: RouteList.feedAndPollCreateScreen,
      name: RouteList.feedAndPollCreateScreen,
      builder: (context, state) => FeedAndPollCreateScreen(),
    ),
  ]);
}
