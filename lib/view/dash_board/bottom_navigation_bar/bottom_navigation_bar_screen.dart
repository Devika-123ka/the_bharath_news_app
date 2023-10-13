import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/dash_board_viewmodel.dart';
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
    AddFeedScreen(),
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
                  ? ImageConstants.heartSelectIcon
                  : ImageConstants.heartUnSelectIcon,
            ),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: _iconWidget(
              context,
              (currentScreenIndex == 1)
                  ? ImageConstants.addFeedSelectIcon
                  : ImageConstants.editUnSelectIcon,
            ),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: _iconWidget(
              context,
              (currentScreenIndex == 2)
                  ? ImageConstants.feedSelectIcon
                  : ImageConstants.feedUnSelectIcon,
            ),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: _iconWidget(
              context,
              (currentScreenIndex == 3)
                  ? ImageConstants.bellSelectIcon
                  : ImageConstants.bellUnSelectIcon,
            ),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: _iconWidget(
              context,
              (currentScreenIndex == 4)
                  ? ImageConstants.userSelectIcon
                  : ImageConstants.userUnSelectIcon,
            ),
          ),
        ],
      ),
      body: screens[currentScreenIndex],
    );
  }

  Widget _iconWidget(BuildContext context, String img) {
    return SvgPicture.asset(
      img,
      height: getSize(context).height * 0.05,
      width: getSize(context).width * 0.05,
    );
  }
}
