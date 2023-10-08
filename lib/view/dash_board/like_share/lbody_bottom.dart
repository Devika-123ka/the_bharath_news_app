import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class BottomContent extends StatelessWidget with BaseContextHelpers {
  const BottomContent({
    super.key,
    required this.news_image_botom_data,
  });
  final String news_image_botom_data;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        
        width: getSize(context).width * 0.92,
        height: getSize(context).height * 0.08,
        color: AppColors.white,
        child: Column(
          children: [
            Text(
              news_image_botom_data,
              style: TextStyle(color: AppColors.sub_title_color),
            ),
          ],
        ),
      ),
    );
  }
}
