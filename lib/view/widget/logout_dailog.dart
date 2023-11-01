import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import '../../common/constants/route_constant.dart';
import '../../data/local_storage.dart';

Future<void> logoutWidget(BuildContext context) {
  return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Are your sure you want to logout?'),
          actions: [
            TextButton(
                onPressed: () async {
                  await LocalStorage.setAuthenticate(false);
                  final userId = await LocalStorage.getUserId();
                  FirebaseMessaging.instance.unsubscribeFromTopic(userId ?? '');
                  Navigator.pushNamedAndRemoveUntil(
                      context, RouteList.loginScreen, (route) => false);
                },
                child: Text('OK')),
            TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Cancel'))
          ],
        );
      });
}
