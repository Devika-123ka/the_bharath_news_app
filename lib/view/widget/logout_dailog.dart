import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/route_constant.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../data/local_storage.dart';

Future<void> logoutWidget(BuildContext context) {
  return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            StringConstants.areYourSureYouWantToLogout.t(context),
            style: TextStyles.body1(),
            textAlign: TextAlign.center,
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                    onPressed: () async {
                      await LocalStorageClass.setAuthenticate(false);
                      final userId = await LocalStorageClass.getUserId();
                      FirebaseMessaging.instance
                          .unsubscribeFromTopic(userId ?? '');
                      Navigator.pushNamedAndRemoveUntil(
                          context, RouteList.loginScreen, (route) => false);
                    },
                    child: Text(
                      StringConstants.oK.t(context),
                      style: TextStyles.body2(color: AppColors.blue),
                    )),
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      StringConstants.cancel.t(context),
                      style: TextStyles.body2(color: AppColors.blue),
                    ))
              ],
            )
          ],
        );
      });
}
