
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';

import '../../common/constants/app_colors.dart';

class LoadingWidget extends StatelessWidget {
  final String? message;

  const LoadingWidget({Key? key, this.message}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Center(
        child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CupertinoActivityIndicator(
          color: AppColors.app_primary_color,
          radius: 30,
        ),
        SizedBox(
          width: 20,
        ),
        Text(message ?? StringConstants.loadingPleaseWait.t(context))
      ],
    ));
  }
}

showLoader(String message, BuildContext context) {
  showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LoadingWidget(message: message),
            ],
          ),
        );
      });
}

hideLoader(BuildContext context) {
  Navigator.pop(context);
}