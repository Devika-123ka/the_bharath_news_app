import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class FeedTitleContent extends StatelessWidget with BaseContextHelpers {
  const FeedTitleContent({super.key, required this.news_Image_title_data});
  final String news_Image_title_data;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      height: getSize(context).height * 0.09,
      width: getSize(context).width * 0.92,
      child: Column(
        children: [
          Text(
            news_Image_title_data,
            style: TextStyle(fontWeight: FontWeight.bold), 
          )
        ],
      ),
    );
  }
}
