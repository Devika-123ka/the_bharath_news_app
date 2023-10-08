import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class FeedThumbnail extends StatelessWidget with BaseContextHelpers {
  const FeedThumbnail({
    super.key,
    required this.news_image,
  });
  final String news_image;
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          height: getSize(context).height * 0.35,
          child: Image.asset(
            news_image,
            fit: BoxFit.fill,
          ),
          decoration: BoxDecoration(
            color: AppColors.app_primary_color,
          ),
        ),
        Positioned(
          bottom: -22,
          left: 330,
          child: Center(
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.app_bgcolor,
              child: Center(
                  child: InkWell(
                onTap: () {
                  print("you like that image");
                },
                child: Icon(
                  Icons.favorite,
                  color: AppColors.app_primary_color,
                ),
              )),
            ),
          ),
        ),
      ],
    );
  }
}
