import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../view_model/notification_viewmodel.dart';
import '../like/like_main_screen.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../feed_screen/feed_screen.dart';
import '../add_feed/add_feed_screen.dart';
import '../notifications/notification_screen.dart';
import '../profile/profile_screen.dart';

// ignore: must_be_immutable
class BottomNavigationHome extends StatelessWidget with BaseContextHelpers {
  BottomNavigationHome({super.key});

  List<dynamic> screens = [
    AllLikedScreen(),
    AddFeedScreen(),
    FeedScreen(),
    NotificationScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    final notificationviewmodel = Provider.of<NotificationViewModel>(context);
    int currentScreenIndex = _dashBoardViewModel.fetchCurrentScreenIndex;
    return Scaffold(
      bottomNavigationBar: _dashBoardViewModel.isBottomNavigationBarVisible
          ? BottomNavigationBar(
              selectedItemColor: AppColors.black,
              type: BottomNavigationBarType.fixed,
              showSelectedLabels: false,
              currentIndex: currentScreenIndex,
              onTap: (value) =>
                  _dashBoardViewModel.updateScreenIndex(value, context),
              items: [
                BottomNavigationBarItem(
                  label: '',
                  icon: _iconWidget(
                    context,
                    (currentScreenIndex == 0)
                        ? ImageConstants.colorlike
                        : ImageConstants.like,
                  ),
                ),
                BottomNavigationBarItem(
                  label: '',
                  icon: _iconWidget(
                    context,
                    (currentScreenIndex == 1)
                        ? ImageConstants.coloredit
                        : ImageConstants.edit,
                  ),
                ),
                BottomNavigationBarItem(
                  label: '',
                  icon: _iconWidget(
                    context,
                    (currentScreenIndex == 2)
                        ? ImageConstants.colorfeed
                        : ImageConstants.feed,
                  ),
                ),
                BottomNavigationBarItem(
                    label: '',
                    icon: notificationviewmodel.response == 0
                        ? SvgPicture.asset(ImageConstants.dotbell)
                        : _iconWidget(
                            context,
                            (currentScreenIndex == 3)
                                ? ImageConstants.colorbell
                                : ImageConstants.bell)),
                BottomNavigationBarItem(
                  label: '',
                  icon: _iconWidget(
                    context,
                    (currentScreenIndex == 4)
                        ? ImageConstants.coloruser
                        : ImageConstants.user,
                  ),
                ),
              ],
            )
          : SizedBox(),
      body: screens[currentScreenIndex],
    );
  }

  Widget _iconWidget(BuildContext context, String img) {
    return SvgPicture.asset(img);
  }
}
