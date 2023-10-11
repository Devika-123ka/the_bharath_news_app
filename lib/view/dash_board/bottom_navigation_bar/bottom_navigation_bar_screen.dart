import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/view/feed_screen/feed_screen.dart';
import '../../../common/constants/image_constants.dart';
import '../../../core/api_mixin.dart';

import 'creator_screen.dart';
import 'favorite_screen.dart';
import 'feed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

class BottomNavigationHome extends StatelessWidget with BaseContextHelpers {
  BottomNavigationHome({super.key});

  @override
  Widget build(BuildContext context) {
    ValueNotifier<int> selectedIndex = ValueNotifier<int>(0);
    return Scaffold(
      body: Center(
        child: ValueListenableBuilder<int>(
          valueListenable: selectedIndex,
          builder: (context, index, child) {
            switch (index) {
              case 0:
                return FavoriteScreen();
              case 1:
                return Creator_screen();
              case 2:
                return FeedScreens();
              case 3:
                return NotificationScreen();
              case 4:
                return ProfileScreen();

              default:
                return Container();
            }
          },
        ),
      ),
      bottomNavigationBar: ValueListenableBuilder<int>(
        valueListenable: selectedIndex,
        builder: (context, index, child) {
          return BottomNavigationBar(
            selectedItemColor: Colors.black,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            currentIndex: index,
            onTap: (newIndex) {
              selectedIndex.value = newIndex;
            },
            items: [
              BottomNavigationBarItem(
                icon: Image.asset(
                  ImageConstants.favoriteicon,
                  height: getSize(context).height * 0.06,
                  width: getSize(context).width * 0.06,
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Image.asset(ImageConstants.editicon,
                 height: getSize(context).height * 0.06,
                  width: getSize(context).width * 0.06,
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Image.asset(ImageConstants.feedicon,
                 height: getSize(context).height * 0.06,
                  width: getSize(context).width * 0.06,
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Image.asset(ImageConstants.notificationicon,
                 height: getSize(context).height * 0.06,
                  width: getSize(context).width * 0.06,
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Image.asset(ImageConstants.person,
                 height: getSize(context).height * 0.06,
                  width: getSize(context).width * 0.06,
                ),
                label: '',
              ),
            ],
          );
        },
      ),
    );
  }
}
