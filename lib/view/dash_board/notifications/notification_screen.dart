import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../core/api_mixin.dart';
import 'allnotification_screen.dart';
import 'package:the_bharat_news_app/view/dash_board/notifications/pollScreen.dart';
//import 'package:the_bharat_news_app/view/dash_board/notifications/tabbar_screen.dart';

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
            
            bottom: const TabBar(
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
            ), // TabBar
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
             
              AllNotificationScreen(
                NotificationTitle: StringConstants.notificationTitle.t(context),
                Writername: StringConstants.writerName.t(context),
                FavoriteImage: ImageConstants.favoriteicon,
                likes: StringConstants.imageLikes.t(context),
                timeimage: ImageConstants.clockpng,
                times: StringConstants.newsUploadtime.t(context),
                Gallery: ImageConstants.gallery,
                placeholder: StringConstants.PlaceholderImage,
              ),
              AllNotificationScreen(
                NotificationTitle: StringConstants.notificationTitle.t(context),
                Writername: StringConstants.writerName.t(context),
                FavoriteImage: ImageConstants.favoriteicon,
                likes: StringConstants.imageLikes.t(context),
                timeimage: ImageConstants.clockpng,
                times: StringConstants.newsUploadtime.t(context),
                Gallery: ImageConstants.gallery,
                placeholder: StringConstants.PlaceholderImage,
              ),
              AllNotificationScreen(
                NotificationTitle: StringConstants.notificationTitle.t(context),
                Writername: StringConstants.writerName.t(context),
                FavoriteImage: ImageConstants.redheart,
                likes: StringConstants.imageLikes.t(context),
                timeimage: ImageConstants.clockpng,
                times: StringConstants.newsUploadtime.t(context),
                Gallery: ImageConstants.gallery,
                placeholder: StringConstants.PlaceholderImage,
              ),
              PollScreen(
                NotificationTitle: StringConstants.notificationTitle.t(context),
                Writername: StringConstants.writerName.t(context),
                FavoriteImage: ImageConstants.favoriteicon,
                likes: StringConstants.imageLikes.t(context),
                timeimage: ImageConstants.clockpng,
                times: StringConstants.newsUploadtime.t(context),
                Gallery: ImageConstants.modi,
              ),
            ],
          ),
          backgroundColor: AppColors.app_bgcolor,
        ), // Scaffold
      ), // DefaultTabController
    ); // MaterialApp
  }
}
