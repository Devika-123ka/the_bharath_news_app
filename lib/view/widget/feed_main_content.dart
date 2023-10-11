import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class FeedMainContent extends StatelessWidget with BaseContextHelpers{
  const FeedMainContent({super.key,required this.feedmaintitle});
  final String feedmaintitle;
  @override
  Widget build(BuildContext context) {
   return Card(
    color: AppColors.app_bgcolor,
    elevation: 0,
    surfaceTintColor: AppColors.app_bgcolor,
    margin: EdgeInsets.symmetric(horizontal: 20),
    child: Text(feedmaintitle,
    style:TextStyles.body1(
      color: AppColors.black) ,),
   );
  }
}