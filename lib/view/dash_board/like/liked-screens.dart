import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/view/dash_board/notifications/notificationcardcomponents.dart';

import '../../../common/constants/constantdata.dart';
import '../../../core/api_mixin.dart';
//import 'notificationcardcomponents.dart';

class LikedFeedScreens extends StatelessWidget with BaseContextHelpers {
  LikedFeedScreens({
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
              favoriteImage: constantData.redFavoriteIcon[index],
              likes: constantData.Likes[index],
              timeImage: constantData.TimeImage[index],
              gallery: constantData.gallery[index],
              placeHolder: constantData.PlaceHolder[index],
              bottomLiftRadius: Radius.circular(20),
              bottomRightRadius: Radius.circular(20),
              notification_update_time: constantData.UpdateTime[index]),
        );
      }),
    );
  }
}
