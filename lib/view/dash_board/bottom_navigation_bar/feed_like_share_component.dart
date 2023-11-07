import 'dart:math';

import 'package:flutter/material.dart';
import '../../../common/constants/image_constants.dart';
import '../../../core/api_mixin.dart';
import '../../../utils/alert_dialog.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/text_styles.dart';

class FeedLikeShareComponent extends StatelessWidget with BaseContextHelpers {
  final int likeCount;
  final String time;
  const FeedLikeShareComponent(
      {super.key, required this.likeCount, required this.time});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 0.5,
              )
            ],
            borderRadius: BorderRadius.circular(25),
            color: AppColors.footerbgcolor),
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              addHorizontal(5),
              rowWidget(ImageConstants.clockpng, time, context),
              rowWidget(
                  ImageConstants.favoriteicon, '$likeCount Likes', context),
              rowWidget(ImageConstants.share, "Share", context),
              PopupMenuButton(
                  onSelected: ( selecteditems) {
                    if (selecteditems == 1) {
                      reportPopUp(context);
                    } else if (selecteditems == 2) {
                      dontrecomendedPopUp(context, 'We won’t recommend you NEWS and Videos from this channel again');
                    }
                    Navigator.pop(context);
                  },
                  itemBuilder: (BuildContext context) => <PopupMenuEntry>[
                        PopupMenuItem(
                            value: 1,
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    reportPopUp(context);
                                  },
                                  child: Text(
                                    "Reporter",
                                    style: TextStyles.body4(
                                        color: AppColors.menutextcolor),
                                  ),
                                ),
                              ],
                            )),
                        PopupMenuItem(
                            value: 2,
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    dontrecomendedPopUp(context,
                                        "We won’t recommend you NEWS and Videos from this channel again");
                                  },
                                  child: Text(
                                    "Don’t recommend",
                                    style: TextStyles.body4(
                                        color: AppColors.menutextcolor),
                                  ),
                                ),
                              ],
                            )),
                      ])
            ],
          ),
        ),
      ),
    );
  }

  Widget rowWidget(icon, String name, BuildContext context) {
    return Row(
      children: [
        Image.asset(icon,
            height: getSize(context).height * 0.04,
            width: getSize(context).width * 0.04),
        addHorizontal(5),
        Text(name,
            style: TextStyles.body1(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
