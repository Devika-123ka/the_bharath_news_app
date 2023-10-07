import 'package:go_router/go_router.dart';
import 'package:the_bharat_news_app/view/dash_board/bottom_navigation_bar/bottom_navigation_bar_screen.dart';
import 'package:the_bharat_news_app/view/dash_board/feed_screen/feed_screen.dart';
import 'package:the_bharat_news_app/view/dash_board/feed_screen/success.dart';

import 'common/constants/route_constant.dart';
import 'view/sample/sample_screen.dart';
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
      path: RouteList.feedScreen,
      name: RouteList.feedScreen,
      builder: (context, state) => FeedScreen(),
    ),
    GoRoute(
      path: RouteList.accountsuccess,
      name: RouteList.accountsuccess,
      builder: (context, state) => SuccessFull(),
    ),
    GoRoute(
      path: RouteList.home,
      name: RouteList.home,
      builder: (context, state) => BottomNavigationHome(),
    ),
  ]);
}
