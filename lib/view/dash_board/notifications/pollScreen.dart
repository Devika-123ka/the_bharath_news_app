import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/view/dash_board/notifications/notificationcardcomponents.dart';
import 'package:the_bharat_news_app/view/dash_board/notifications/usersjudgescreen.dart';
import '../../../common/constants/constantdata.dart';
import 'pollscomponents.dart';


import '../../../core/api_mixin.dart';

class PollScreens extends StatelessWidget with BaseContextHelpers {
  const PollScreens({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: 
        constantData.NotificationTitle.length, 
        itemBuilder: (context, index) {
           return  Column(
             children: [
               NotificationCard(
                NotificationTitle: constantData.NotificationTitle[index],
                Writername: constantData.WriterName[index],
                 FavoriteImage: constantData.FavoriteImage[index],
                likes: constantData.Likes[index],
                 timeimage: constantData.TimeImage[index],
                Gallery: constantData.newsimage[index],
                // imagehight: 0.3,
                // imagewidth: 0.3,
                // cardhight: 10,
                // cardwidth: 10,
                placeholder: "",
        notification_update_time: constantData.UpdateTime[index]),
        BottomUsersJudge(),
             ],
           );
           //pollsComponents(
          //     NotificationTitle: constantData.NotificationTitle[index],
          //     Writername: constantData.WriterName[index],
          //     FavoriteImage: constantData.FavoriteImage[index],
          //     likes: constantData.Likes[index],
          //     timeimage: constantData.TimeImage[index],
          //     Notification_update_time: constantData.UpdateTime[index],
          //     Gallery: constantData.newsimage[index]);
        });
  }
}
