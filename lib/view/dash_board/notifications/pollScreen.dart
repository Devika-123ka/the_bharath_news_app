import 'package:flutter/material.dart';
import 'notificationcardcomponents.dart';
import 'usersjudgescreen.dart';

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
                  NotificationTitle: constantData.NotificationTitle[index],
                  Writername: constantData.WriterName[index],
                  FavoriteImage: constantData.FavoriteImage[index],
                  likes: constantData.Likes[index],
                  timeimage: constantData.TimeImage[index],
                  Gallery: constantData.newsimage[index],
                  placeholder: "",
                  notification_update_time: constantData.UpdateTime[index]),
              BottomUsersJudge(),
              addVertical(15),
            ],
          );
        });
  }
}
