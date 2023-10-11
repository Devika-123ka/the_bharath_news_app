import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';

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
      height: getSize(context).height * 0.07,
      width: getSize(context).width * 0.92,
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            iconAndNames(ImageConstants.clockpng, image_upload_time, context),
            iconAndNames(
                ImageConstants.favoriteicon, image_upload_likes, context),
            InkWell(
                onTap: () {
                  Share.share(share_project_bundle_id);
                },
                child: iconAndNames(
                  ImageConstants.share,
                  image_uplod_share,
                  context,
                )),
            iconAndNames(ImageConstants.kebabmenu, kebab_name, context),
          ],
        ),
      ),
      decoration: BoxDecoration(
        color: AppColors.app_bgcolor,
        border: Border.all(width: 0.2, color: AppColors.border_color),
        borderRadius: BorderRadius.circular(28),
      ),
    );
  }

  Widget iconAndNames(var iconimage, String iconname, BuildContext context) {
    return Row(
      children: [
        Image.asset(iconimage,
            height: getSize(context).height * 0.04,
            width: getSize(context).width * 0.04),
        addHorizontal(5),
        Text(
          iconname,
          style: TextStyles.body1(color: AppColors.black),
        ),
      ],
    );
  }
}
