import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:the_bharat_news_app/view/dash_board/notifications/allnotification_screen.dart';

class NotificationScreen extends StatelessWidget with BaseContextHelpers{
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.slidercolor.withOpacity(0.3),
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0.5,
        title: Padding(
        padding: const EdgeInsets.only(top: 23,bottom: 21,left: 20),
        child: Text( StringConstants.AllNotifications,),
      ),),
      body:
      Column(
        children: [
          addVertical(25),
          Expanded(child: AllNotificationScreen()),
        ],
      ) ,
    );
  }
}
