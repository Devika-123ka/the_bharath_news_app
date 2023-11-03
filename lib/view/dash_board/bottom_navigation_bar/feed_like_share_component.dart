import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/image_constants.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:the_bharat_news_app/utils/alert_dialog.dart';
import 'package:the_bharat_news_app/view/dash_board/bottom_navigation_bar/report_popup_screen.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/text_styles.dart';

class FeedLikeShareComponent extends StatelessWidget with BaseContextHelpers {
  final String hours;
  final String likescount;
  const FeedLikeShareComponent(
      {super.key, required this.hours, required this.likescount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 1,
              )
            ],
            borderRadius: BorderRadius.circular(25),
            color: AppColors.footerbgcolor),
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              rowWidget(ImageConstants.clockpng, hours, context),
              rowWidget(ImageConstants.favoriteicon, likescount, context),
              rowWidget(ImageConstants.share, "Share", context),
              PopupMenuButton(
                  itemBuilder: (BuildContext context) => <PopupMenuEntry>[
                        PopupMenuItem(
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
