import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';


class FeedSubContent extends StatelessWidget with BaseContextHelpers{
const FeedSubContent ({super.key,required this.feedsubcontent});
final String feedsubcontent;
@override
Widget build(BuildContext context) {
 return Card(
  elevation: 0,
    surfaceTintColor: AppColors.app_bgcolor,
  color: AppColors.app_bgcolor,
  margin: EdgeInsets.symmetric(horizontal: 20),
  child: Text(feedsubcontent,style: TextStyles.body2(color: AppColors.black),),
  
 );
  }

}