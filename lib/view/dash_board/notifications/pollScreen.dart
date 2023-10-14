import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/constantdata.dart';
import 'package:the_bharat_news_app/view/dash_board/notifications/pollscomponents.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';

class PollScreen extends StatelessWidget with BaseContextHelpers {
  const PollScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: constantData.NotificationTitle.length, 
        itemBuilder: (context, index) {
          return pollsComponents(
              NotificationTitle: constantData.NotificationTitle[index],
              Writername: constantData.WriterName[index],
              FavoriteImage: constantData.FavoriteImage[index],
              likes: constantData.Likes[index],
              timeimage: constantData.TimeImage[index],
              Notification_update_time: constantData.UpdateTime[index],
              Gallery: constantData.newsimage[index]);
        });
  }
}
