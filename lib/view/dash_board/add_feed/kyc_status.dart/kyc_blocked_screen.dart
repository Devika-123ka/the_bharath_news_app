import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:the_bharat_news_app/view/dash_board/add_feed/feed_dilogue_boxes/kyc_pending_dialoguebox.dart';

class KycBlockedScreen extends StatelessWidget with BaseContextHelpers{
  const KycBlockedScreen({super.key});
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    backgroundColor: AppColors.white,
    body: Container(
      child: Center(
        child:accountBlocked(context) ,
      ),
    ),
   );
  }
}