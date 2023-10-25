import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../widget/text_field.dart';

class FeedVideo extends StatelessWidget with BaseContextHelpers{
  const FeedVideo({super.key});
  @override
  Widget build(BuildContext context) {
    return InputTextField(
                  isfilled: true,
                  fillcolor: AppColors.white,
                  keyboardType: TextInputType.url,
                  hintText: 'https://www.youtube.com/videolink',
                  contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  hintstyle: TextStyles.body2(
                      color: AppColors.sub_title_color.withOpacity(0.4)),
                  enableBorderColor: AppColors.white,
                );
  }
}