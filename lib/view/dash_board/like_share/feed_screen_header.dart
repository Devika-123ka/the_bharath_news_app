import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/image_constants.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class FeedScreenHeader extends StatelessWidget with BaseContextHelpers {
  const FeedScreenHeader({
    super.key,
    required this.circle_avatar_radus,
    required this.circle_avatar_image,
    required this.circle_avatar_image_usename,
    this.Search_icon,
  });
  final double circle_avatar_radus;
  final String circle_avatar_image;
  final String circle_avatar_image_usename;

  final Widget? Search_icon;

  @override
  Widget build(BuildContext context) {
    return Container(
    
      color: AppColors.black,
      child: Row(
        children: [
          addHorizontal(20),
          CircleAvatar(
            radius: circle_avatar_radus,
            backgroundImage: AssetImage(circle_avatar_image),
          ),
          addHorizontal(4),
          Text(
            circle_avatar_image_usename,
            style: TextStyles.body4(color: AppColors.error_message_color),
          ),
          addHorizontal(170),
          Search_icon ??
              Icon(
                Icons.search,
                color: AppColors.white,
              ),
          addHorizontal(20),
          Image.asset(
            ImageConstants.kebabmenu,
            color:AppColors.white,
      
          )
        ],
      ),
    );
  }
}
