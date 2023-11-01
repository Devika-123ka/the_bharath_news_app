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
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: NotificationCard(
            notificationTitle: constantData.NotificationTitle[index],
            writerName: constantData.WriterName[index],
            favoriteImage: constantData.FavoriteImage[index],
            likes: constantData.Likes[index],
            timeImage: constantData.TimeImage[index],
            gallery: constantData.gallery[index],
            placeHolder: constantData.PlaceHolder[index],
            bottomLiftRadius: Radius.circular(20),
            bottomRightRadius: Radius.circular(20),
            notification_update_time: constantData.UpdateTime[index],
          ),
        );
      }),
    );
  }
}
