import 'package:flutter/material.dart';
import '../../../common/constants/constantdata.dart';
import 'notificationcardcomponents.dart';

import '../../../core/api_mixin.dart';

class AllNotificationScreen extends StatelessWidget with BaseContextHelpers {
  AllNotificationScreen({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return ListView.builder(
      itemCount: constantData.NotificationTitle.length,
      itemBuilder: ((context, index) {
        return NotificationCard(
            NotificationTitle: constantData.NotificationTitle[index],
            Writername: constantData.WriterName[index],
             FavoriteImage: constantData.FavoriteImage[index],
            likes: constantData.Likes[index],
             timeimage: constantData.TimeImage[index],
            Gallery: constantData.gallery[index],
            // imagehight: 0.03,
            // imagewidth: 0.03,
            // cardhight: 20,
            // cardwidth: 20,
            placeholder: constantData.PlaceHolder[index],
        notification_update_time: constantData.UpdateTime[index]);
        //NotificationCard(NotificationTitle: constantData.NotificationTitle[index], Writername: constantData.WriterName[index], FavoriteImage: FavoriteImage, likes: constantData.Time[index], timeimage: timeimage,  Gallery: Gallery, placeholder: , notification_update_time: notification_update_time)
      }),
    );
  }
}
