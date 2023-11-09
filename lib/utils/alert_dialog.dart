import 'package:flutter/material.dart';
import '../common/extenstions/string_extenstions.dart';
import '../common/constants/string_constants.dart';
import '../common/constants/text_styles.dart';
import '../common/constants/app_colors.dart';
import '../view/dash_board/bottom_navigation_bar/report_popup_screen.dart';

alertPopup(BuildContext context, String message) {
  return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(title: Text(message), actions: [
          TextButton(
              onPressed: () async {
                Navigator.pop(context);
              },
              child: Text(
                StringConstants.oK.t(context),
                style: TextStyles.body2(color: AppColors.blue),
              )),
        ]);
      });
}

// toastmessage(String message) {
//   return Fluttertoast.showToast(
//       fontSize: 16,
//       backgroundColor: AppColors.blue,
//       textColor: AppColors.white,
//       msg: message,
//       gravity: ToastGravity.TOP);
// }

dontrecomendedPopUp(BuildContext context, String message) {
  return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
            title: Text(
              message,
              style: TextStyles.body3(color: AppColors.menutextcolor),
            ),
            actions: [
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                        onPressed: () async {
                          //  Navigator.pop(context);
                        },
                        child: Text(
                          StringConstants.yess.t(context),
                          style: TextStyles.body2(color: AppColors.blue),
                        )),
                    TextButton(
                        onPressed: () async {
                          Navigator.pop(context);
                        },
                        child: Text(
                          StringConstants.Noo.t(context),
                          style: TextStyles.body2(color: AppColors.blue),
                        )),
                  ],
                ),
              ),
            ]);
      });
}

reportPopUp(BuildContext context) {
  return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          contentPadding: EdgeInsets.all(8),
            title: Text(StringConstants.reportNews.t(context)),
            content: ReportPopUpScreen());
      });
}

