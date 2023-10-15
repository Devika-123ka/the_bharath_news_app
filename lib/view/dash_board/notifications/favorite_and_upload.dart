import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class FavoriteAndTime extends StatelessWidget with BaseContextHelpers {
  const FavoriteAndTime({super.key,
  required this.FavoriteImage,
    required this.likes,
    required this.timeimage,
    required this.notification_update_time
  });
 final String FavoriteImage;
  final String likes;
  final String timeimage;
   final String notification_update_time;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          FavoriteImage,
          height: getSize(context).height * 0.02,
          width: getSize(context).height * 0.02,
        ),
        addHorizontal(5),
        Text(likes),
        addHorizontal(10),
        Image.asset(
          timeimage,
          height: getSize(context).height * 0.02,
          width: getSize(context).height * 0.02,
        ),
        addHorizontal(5),
        Text(notification_update_time)
      ],
    );
  }
}
