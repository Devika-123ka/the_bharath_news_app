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
      this.time,
      this.favorite});

  final String image_upload_time;
  final String image_upload_likes;
  final String image_uplod_share;
  final String share_project_bundle_id;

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
            Row(
              children: [
                
                Image.asset(
                  ImageConstants.clockSvg,
                  height: getSize(context).height*0.05,
                  width: getSize(context).width*0.05,
                ),
                addHorizontal(5),
                Text(
                  image_upload_time,
                  
                  style: TextStyles.body1(color: AppColors.black),
                ),
              ],
            ),
            Row(
              children: [
                favorite ?? Icon(Icons.favorite),
                addHorizontal(5),
                Text(image_upload_likes,
                    style: TextStyles.body1(color: AppColors.black)),
              ],
            ),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    Share.share(share_project_bundle_id);
                  },
                  child: Icon(Icons.share),
                ),
                addHorizontal(5),
                Text(image_uplod_share,
                    style: TextStyles.body1(color: AppColors.black))
              ],
            ),
            Image.asset(
              ImageConstants.kebabmenu,
              color: AppColors.black,
            )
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
}
