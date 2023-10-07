import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'creator_screen.dart';
import 'favorite_screen.dart';
import 'feed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';



class BottomNavigationHome extends StatelessWidget {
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
                return notification();
              case 4:
                return profile();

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
                icon: Icon(Icons.favorite),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.edit_outlined),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.notification_add),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: '',
              ),
            ],
          );
        },
      ),
    );
  }
}
