import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/image_constants.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class BottomShareLike extends StatelessWidget with BaseContextHelpers {
  const BottomShareLike(
      {super.key,
      required this.image_upload_time,
      required this.image_upload_likes,
      required this.share_project_bundle_id,
      required this.image_uplod_share,
      required this.kebab_name,
      required this.share_image,
      this.time,
      this.favorite});

  final String image_upload_time;
  final String image_upload_likes;
  final String image_uplod_share;
  final String share_project_bundle_id;
  final String kebab_name;
  final String share_image;

  final Widget? time;
  final Widget? favorite;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: getSize(context).height * 0.08,
      width: getSize(context).width * 0.92,
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            iconAndNames(ImageConstants.clockpng, image_upload_time,
                getSize(context).height * 0.05, getSize(context).width * 0.05),
            iconAndNames(ImageConstants.favoriteicon, image_upload_likes,
                getSize(context).height * 0.05, getSize(context).width * 0.05),
            InkWell(
                onTap: () {
                  Share.share(share_project_bundle_id);
                },
                child: iconAndNames(
                    ImageConstants.share,
                    image_uplod_share,
                    getSize(context).height * 0.05,
                    getSize(context).width * 0.05)),
            iconAndNames(ImageConstants.kebabmenu, kebab_name,
                getSize(context).height * 0.05, getSize(context).width * 0.05),
          ],
        ),
      ),
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: AppColors.white),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: AppColors.black,
          ),
          BoxShadow(
            color: AppColors.white,
            offset: Offset(0.0, 0.0),
            blurRadius: 1.0,
            spreadRadius: 0.0,
          ),
        ],
      ),
    );
  }

  Widget iconAndNames(
      var iconimage, String iconname, double height, double width) {
    return Row(
      children: [
        Image.asset(iconimage, height: height, width: width),
        addHorizontal(5),
        Text(
          iconname,
          style: TextStyles.body1(color: AppColors.black),
        ),
      ],
    );
  }
}
