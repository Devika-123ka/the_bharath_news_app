import 'package:flutter/material.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import 'favorite_and_upload.dart';

class NotificationCard extends StatelessWidget with BaseContextHelpers {
  const NotificationCard(
      {super.key,
      required this.notificationTitle,
      required this.writerName,
      required this.favoriteImage,
      required this.likes,
      required this.timeImage,
      required this.gallery,
      this.placeHolder,
      required this.notification_update_time,
      required this.bottomLiftRadius,
      required this.bottomRightRadius});
  final String notificationTitle;
  final String writerName;
  final String favoriteImage;
  final String likes;
  final String timeImage;
  final String gallery;
  final String? placeHolder;
  final String notification_update_time;
  final Radius bottomRightRadius;
  final Radius bottomLiftRadius;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15,),
        child: Card(
          elevation: 0,
          color: AppColors.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: bottomLiftRadius,
                  bottomRight: bottomRightRadius)),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    addHorizontal(15),
                    Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      color: AppColors.slidercolor,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              gallery,
                              height: getSize(context).height * 0.04,
                              width: getSize(context).width * 0.12,
                            ),
                            Text(
                              placeHolder ?? StringConstants.PlaceholderImage,
                              style: TextStyles.body1(
                                  fontSize: 4, color: AppColors.black),
                            ),
                            addVertical(10)
                          ],
                        ),
                      ),
                    ),
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 15,left: 10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                                text: TextSpan(
                                    text: notificationTitle,
                                    style: TextStyles.body1(
                                        fontWeight: FontWeight.normal,
                                        color: AppColors.app_text_color,
                                        fontSize: 16),
                                    children: <TextSpan>[
                                  TextSpan(
                                    text: "By ",
                                    style: TextStyles.body1(
                                        fontWeight: FontWeight.normal,
                                        color: AppColors.app_text_color,
                                        fontSize: 16),
                                  ),
                                  TextSpan(
                                      text: writerName,
                                      style: TextStyles.body1(
                                          fontWeight: FontWeight.normal,
                                          color: AppColors.error_message_color,
                                          fontSize: 16))
                                ])),
                            addVertical(10),
                            FavoriteAndTime(
                                favoriteImage: favoriteImage,
                                likes: likes,
                                timeImage: timeImage,
                                notification_update_time:
                                    notification_update_time)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
