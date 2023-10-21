import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../common/constants/route_constant.dart';
import '../../data/local_storage.dart';
import '../../view_model/dash_board_viewmodel.dart';

Future<void> logoutWidget(BuildContext context) {
  final dashBoardViewModel =
      Provider.of<DashBoardViewModel>(context, listen: false);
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
                  dashBoardViewModel.screenIndex = 2;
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
