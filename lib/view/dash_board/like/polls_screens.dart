import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/view/dash_board/notifications/notificationcardcomponents.dart';
import 'package:the_bharat_news_app/view/dash_board/like/usersjudgescreen.dart';
//import 'notificationcardcomponents.dart';
//import 'usersjudgescreen.dart';

import '../../../common/constants/constantdata.dart';
import '../../../core/api_mixin.dart';

class PollScreens extends StatelessWidget with BaseContextHelpers {
  const PollScreens({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: constantData.NotificationTitle.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              
              NotificationCard(
                  notificationTitle: constantData.NotificationTitle[index],
                  writerName: constantData.WriterName[index],
                  favoriteImage: constantData.FavoriteImage[index],
                  likes: constantData.Likes[index],
                  timeImage: constantData.TimeImage[index],
                  gallery: constantData.newsimage[index],
                  bottomLiftRadius: Radius.circular(0),
                  bottomRightRadius: Radius.circular(0),
                  placeHolder: "",
                  notification_update_time: constantData.UpdateTime[index]
                  ),
              BottomUsersJudge(),
              addVertical(15)
        
            ],
          );
        });
  }
}
