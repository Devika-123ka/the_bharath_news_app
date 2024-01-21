import 'package:flutter/material.dart';
import 'view/user_instruction_intro_screens/swipe_up_screen.dart';
import 'view/dash_board/add_feed/all_feed/create_feed_poll_full_content/create_active_feed_full_screen.dart';
import 'view/dash_board/add_feed/all_feed/create_feed_poll_full_content/create_active_poll_full_screen.dart';
import 'view/dash_board/add_feed/all_feed/create_feed_poll_full_content/inactive_feed_full_screen.dart';
import 'view/dash_board/add_feed/all_feed/create_feed_poll_full_content/inactive_polls_full_screen.dart';
import 'view/dash_board/feed_screen/right_swipe_screens/show_full_details_feed.dart';
import 'view/dash_board/feed_screen/right_swipe_screens/show_full_details_polls.dart';
import 'view/dash_board/like/followed_full_content_screen.dart';
import 'view/dash_board/like/like_full_content_screen.dart';
import 'view/dash_board/like/polls_content_full_screen.dart';
import 'view/widget/account_delete_popup.dart';
import 'view/dash_board/add_feed/create_news_multiselection/category_selection.dart';
import 'view/dash_board/add_feed/create_news_multiselection/district_selection.dart';
import 'view/dash_board/add_feed/create_news_multiselection/state_selection.dart';
import 'view/dash_board/feed_screen/right_swipe_screens/post_user_pofile_screen.dart';
import 'view/search_screen/search_ list_screen.dart';
import 'view/select_perfernces/select_news_preference.dart';
import 'view/faq_screen/faq_screen.dart';
import 'view/dash_board/add_feed/feed_creating_process/preview_screen.dart';
import 'view/dash_board/add_feed/kyc_status.dart/post_successfull.dart';
import 'view/search_screen/searchscreen.dart';
import 'common/constants/route_constant.dart';
import 'view/dash_board/add_feed/all_feed/created_feed_screen.dart';
import 'view/dash_board/add_feed/all_feed/feed_creating_screen.dart';
import 'view/dash_board/add_feed/all_feed/created_poll_screen.dart';
import 'view/dash_board/add_feed/create_feed_login_screen.dart';
import 'view/dash_board/add_feed/feed_creating_process/create_step1.dart';
import 'view/dash_board/add_feed/feed_creating_process/create_step2.dart';
import 'view/dash_board/add_feed/feed_creating_process/create_step3_screen.dart';
import 'view/dash_board/add_feed/kyc_screen.dart';
import 'view/dash_board/bottom_navigation_bar/bottom_navigation_bar_screen.dart';
import 'view/dash_board/feed_screen/feed_screen.dart';
import 'view/dash_board/profile/profile_screen.dart';
import 'view/login_screen/login_screen.dart';
import 'view/onboarding_screen/onboarding_screen.dart';
import 'view/onboarding_screen/pre_login_screen.dart';
import 'view/otp_screen/otp_screen.dart';
import 'view/select_perfernces/select_category.dart';
import 'view/select_perfernces/select_districts.dart';
import 'view/select_perfernces/select_state_preference.dart';
import 'view/select_languages/select_languages.dart';
import 'view/splash/splash_screen.dart';
import 'view/widget/account_delete_component.dart';


class Routes {
  static Map<String, WidgetBuilder> get routes {
    return {
      RouteList.splash: (context) => SplashScreen(),
      RouteList.loginScreen: (context) => LoginScreen(),
      RouteList.otpScreen: (context) => OTPScreen(),
      RouteList.onboardingScreen: (context) => OnBoardingScreen(),
      RouteList.preLoginScreen: (context) => PreLoginScreen(),
      RouteList.homeScreen: (context) => BottomNavigationHome(),
      RouteList.creatingFeedLoginScreen: (context) => CreatingFeedScreen(),
      RouteList.profileScreen: (context) => ProfileScreen(),
      RouteList.feedCreatingScreen: (context) => FeedCreatingScreen(),
      RouteList.feedStepOne: (context) => FeedStepOne(),
      RouteList.feedStepThree: (context) => FeedStepThree(),
      RouteList.feedStepTwo: (context) => FeedStepTwo(),
      RouteList.createdPoll: (context) => CreatedPoll(),
      RouteList.createdFeed: (context) => CreatedFeed(),
      RouteList.kycScreen: (context) => KycScreen(),
      RouteList.feedScreens: (context) => FeedScreen(),
      RouteList.selectCategory: (context) => SelectCategory(),
      RouteList.selectDistricts: (context) => SelectDistrict(),
      RouteList.selectlanguagesScreen: (context) => SelectlanguagesScreen(),
      RouteList.newFeed: (context) => PreviewScreen(),
      RouteList.postCreatedSuccessScreen: (context) =>
          PostCreatedSuccessScreen(),
      RouteList.searchScreen: (context) => SearchScreen(),
      RouteList.selectNewsPreference: (context) => SelectNewsPreference(),
      RouteList.faqScreen: (context) => FaqScreen(),
      RouteList.selectStatePreference: (context) => SelectStatePreference(),
      RouteList.accountDeleteSuccessScreen: (context) =>
          AccountDeleteSuccessScreen(),
      RouteList.stateSelection: (context) => StateSelection(),
      RouteList.districtSelection: (context) => DistrictSelection(),
      RouteList.categorySelection: (context) => CategorySelection(),
      RouteList.postUserProfileScreen: (context) => PostUserProfileScreen(),
      RouteList.searchListScreen: (context) => SearchListScreen(),
      RouteList.accountDeletePopScreen: (context) => AccountDeletePopScreen(),
      RouteList.likeFullDetailsScreen: (context) => LikeFullContentScreen(),
      RouteList.postUserFeedFullDetailsScreen: (context) =>
          ShowFullDetailsPostUserFeeds(),
      RouteList.postUserPollFullDetailsScreen: (context) =>
          ShowFullDetailsPolls(),
      RouteList.pollsConectFullScreen: (context) => PollsContentFullScreen(),
      RouteList.followedConectFullScreen: (context) => FollowedFullContentScreen(),
      RouteList.swipeUpScreen: (context) => SwipeUpScreen(),
      RouteList.createActiveFeedFullScreen: (context) =>
          CreateActiveFeedFullScreen(),
      RouteList.createInActiveFeedFullScreen: (context) =>
          CreateInActiveFeedFullScreen(),
      RouteList.createActivePollFullScreen: (context) =>
          CreateActivePollFullScreen(),
      RouteList.createInActivePollFullScreen: (context) =>
          InactivePollsFullScreen(),

    };
  }
}
