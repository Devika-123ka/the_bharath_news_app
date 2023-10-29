import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';

class ActiveFeedComponent extends StatelessWidget with BaseContextHelpers {
  const ActiveFeedComponent(
      {super.key,
      required this.notificationTitle,
      required this.writerName,
      required this.like,
      required this.timeImage,
      required this.gallery,
      this.placeHolder,
      required this.notification_update_time,
      required this.bottomLiftRadius,
      required this.isLike,
      required this.bottomRightRadius});

  final String notificationTitle;
  final String writerName;
  final String like;
  final String timeImage;
  final String gallery;
  final String? placeHolder;
  final String notification_update_time;
  final Radius bottomRightRadius;
  final Radius bottomLiftRadius;
  final bool isLike;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
        ),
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
                          borderRadius: BorderRadius.circular(20)),
                      color: const Color.fromRGBO(217, 217, 217, 1),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.network(
                          gallery,
                          fit: BoxFit.cover,
                          height: getSize(context).height * 0.14,
                          width: getSize(context).width * 0.23,
                        ),
                      ),
                    ),
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 15, left: 15),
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
                                    text: " By ",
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
                            Row(
                              children: [
                                isLike
                          ? Icon(
                              Icons.favorite,
                              color: AppColors.app_primary_color,
                            )
                          : Icon(
                              Icons.favorite_outline_outlined,
                              color: AppColors.app_text_color,
                            ),
                                // Image.asset(
                                //   favoriteImage,
                                //   height: getSize(context).height * 0.02,
                                //   width: getSize(context).height * 0.02,
                                // ),
                                addHorizontal(8),
                                Text(like),
                                Spacer(),
                                Image.asset(
                                  timeImage,
                                  height: getSize(context).height * 0.02,
                                  width: getSize(context).height * 0.02,
                                ),
                                addHorizontal(8),
                                Text(notification_update_time),
                                addHorizontal(8),
                                SvgPicture.asset(
                                  ImageConstants.checkcircle,
                                  fit: BoxFit.fitWidth,
                                  height: getSize(context).height * 0.02,
                                  width: getSize(context).height * 0.02,
                                ),
                                addHorizontal(5),
                              ],
                            ),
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
