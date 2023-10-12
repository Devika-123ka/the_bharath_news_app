import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../add_feed/create_feed_poll.dart';
import '../feed_screen/feed_screen.dart';
import '../add_feed/add_feed_screen.dart';
import '../like/like_screen.dart';
import '../notifications/notification_screen.dart';
import '../profile/profile_screen.dart';

// ignore: must_be_immutable
class BottomNavigationHome extends StatelessWidget with BaseContextHelpers {
  BottomNavigationHome({super.key});

  List<dynamic> screens = [
    LikeScreen(),
    CreateFeedPoll(),
    FeedScreen(),
    NotificationScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    int currentScreenIndex = _dashBoardViewModel.fetchCurrentScreenIndex;

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: AppColors.black,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        currentIndex: currentScreenIndex,
        onTap: (value) => _dashBoardViewModel.updateScreenIndex(value),
        items: [
          BottomNavigationBarItem(
            label: '',
            icon: _iconWidget(
              context,
              (currentScreenIndex == 0)
                  ? ImageConstants.favoriteicons
                  : ImageConstants.favoriteicon,
            ),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: _iconWidget(
              context,
              (currentScreenIndex == 1)
                  ? ImageConstants.editicon
                  : ImageConstants.editicon,
            ),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: _iconWidget(
              context,
              (currentScreenIndex == 2)
                  ? ImageConstants.feedicon
                  : ImageConstants.feedicon,
            ),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: _iconWidget(
              context,
              (currentScreenIndex == 3)
                  ? ImageConstants.notificationicon
                  : ImageConstants.notificationicon,
            ),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: _iconWidget(
              context,
              (currentScreenIndex == 4)
                  ? ImageConstants.person
                  : ImageConstants.person,
            ),
          ),
        ],
      ),
      body: screens[currentScreenIndex],
    );
  }

  Widget _iconWidget(BuildContext context, String img) {
    return Image.asset(
      img,
      height: getSize(context).height * 0.05,
      width: getSize(context).width * 0.05,
    );
  }
}
