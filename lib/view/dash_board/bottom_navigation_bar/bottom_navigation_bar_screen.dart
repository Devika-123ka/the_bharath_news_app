import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/image_constants.dart';
import '../../../core/api_mixin.dart';
import 'creator_screen.dart';
import 'favorite_screen.dart';
import 'feed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
import 'secondindexprovider.dart';

class BottomNavigationHome extends StatelessWidget with BaseContextHelpers {
  List<dynamic> screens = [
    FavoriteScreen(),
    Creator_screen(),
    FeedScreens(),
    NotificationScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    //first data provider
    final _screenindexprovider = Provider.of<screenIndexProvider>(context);
    int currentScreenIndex = _screenindexprovider.fetchCurrentScreenIndex;
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        currentIndex: currentScreenIndex,
        onTap: (value) => _screenindexprovider.updateScreenIndex(value),
        items: [
          BottomNavigationBarItem(
              label: '',
              icon: Image.asset(
                (currentScreenIndex == 0)
                    ? ImageConstants.favoriteicons
                    : ImageConstants.favoriteicon,
                height: getSize(context).height * 0.05,
                width: getSize(context).width * 0.05,
              ),
              backgroundColor: Colors.green),
          BottomNavigationBarItem(
            label: '',
            icon: Image.asset(
                (currentScreenIndex == 1)
                    ? ImageConstants.editicon
                    : ImageConstants.editicon,
                height: getSize(context).height * 0.05,
                width: getSize(context).width * 0.05),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: Image.asset(
                (currentScreenIndex == 2)
                    ? ImageConstants.feedicon
                    : ImageConstants.feedicon,
                height: getSize(context).height * 0.05,
                width: getSize(context).width * 0.05),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: Image.asset(
                (currentScreenIndex == 3)
                    ? ImageConstants.notificationicon
                    : ImageConstants.notificationicon,
                height: getSize(context).height * 0.05,
                width: getSize(context).width * 0.05),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: Image.asset(
                (currentScreenIndex == 4)
                    ? ImageConstants.person
                    : ImageConstants.person,
                height: getSize(context).height * 0.05,
                width: getSize(context).width * 0.05),
          ),
        ],
      ),
      body: screens[currentScreenIndex],
    );
  }
}
