import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/view/dash_board/notifications/followed_screen.dart';
import 'package:the_bharat_news_app/view/dash_board/notifications/liked_screen.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import 'allnotification_screen.dart';
import 'pollScreen.dart';

class NotificationScreen extends StatelessWidget with BaseContextHelpers {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            bottom: TabBar(
              indicatorColor: AppColors.app_primary_color,
              labelColor: AppColors.black,
              dividerColor: AppColors.app_bgcolor,
              indicatorSize: TabBarIndicatorSize.tab,
              unselectedLabelColor: AppColors.app_text_color,
              tabs: [
                Tab(text: (StringConstants.Notifications)),
                Tab(
                  text: (StringConstants.Followed),
                ),
                Tab(
                  text: (StringConstants.Liked),
                ),
                Tab(
                  text: (StringConstants.Polls),
                ),
              ],
            ),
            title: Center(
              child: Text(
                StringConstants.AllNotifications,
                style: TextStyles.subtitle(),
              ),
            ),
            backgroundColor: AppColors.app_bgcolor,
          ),
          body: TabBarView(
            children: [
              AllNotificationScreen(),
              FollowedScreen(),
              LikedFeedScreen(),
              PollScreens(),
            ],
          ),
          backgroundColor: AppColors.app_bgcolor,
        ), // Scaffold
      ), // DefaultTabController
    ); // MaterialApp
  }
}
