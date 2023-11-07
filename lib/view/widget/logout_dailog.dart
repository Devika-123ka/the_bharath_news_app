import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';

import '../../common/constants/route_constant.dart';
import '../../common/constants/text_styles.dart';
import '../../data/local_storage.dart';

Future<void> logoutWidget(BuildContext context) {
  return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Are your sure you want to logout?',style:TextStyles.body1() ,),
          actions: [
            TextButton(
                onPressed: () async {
                  await LocalStorage.setAuthenticate(false);
                  final userId = await LocalStorage.getUserId();
                  FirebaseMessaging.instance.unsubscribeFromTopic(userId ?? '');
                  Navigator.pushNamedAndRemoveUntil(
                      context, RouteList.loginScreen, (route) => false);
                },
                child: Text('OK',style: TextStyles.body4(color: AppColors.app_primary_color),)),
            TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Cancel',style: TextStyles.body4(color: AppColors.app_primary_color)))
          ],
        );
      });
}
