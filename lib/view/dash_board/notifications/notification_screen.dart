import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../core/api_mixin.dart';
import 'allnotification_screen.dart';

class NotificationScreen extends StatelessWidget with BaseContextHelpers{
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.slidercolor.withOpacity(0.3),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
        elevation: 0.5,
        title: Padding(
        padding: const EdgeInsets.only(top: 23,bottom: 21,left: 20),
        child: Text( StringConstants.allNotification.t(context),),
      ),),
      body:Center(
        child: Text('Coming Soon',style:TextStyles.subtitle(fontSize: 32),),
      )
     /* Column(
        children: [
          addVertical(25),
          Expanded(child: AllNotificationScreen()),
        ],
      ) ,*/
    );
  }
}
