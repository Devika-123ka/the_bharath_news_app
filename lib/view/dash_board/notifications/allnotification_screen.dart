import 'package:flutter/material.dart';

import '../../../common/constants/constantdata.dart';
import '../../../core/api_mixin.dart';
import 'notificationcardcomponents.dart';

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
            placeholder: constantData.PlaceHolder[index],
            notification_update_time: constantData.UpdateTime[index]);
      }),
    );
  }
}
