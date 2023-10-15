import 'package:flutter/material.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';

class NotificationCard extends StatelessWidget with BaseContextHelpers {
  const NotificationCard(
      {super.key,
      required this.NotificationTitle,
      required this.Writername,
      required this.FavoriteImage,
      required this.likes,
      required this.timeimage,
      required this.Gallery,
      this.placeholder,
      // required this.imagehight,
      // required this.imagewidth,
      // required this.cardhight,
      // required this.cardwidth,
      // this.color,
      required this.notification_update_time});
  final String NotificationTitle;

  final String Writername;
  final String FavoriteImage;
  final String likes;
  final String timeimage;
  //final Color? color;
  // final double cardhight;
  // final double cardwidth;
  // final double imagehight;
  // final double imagewidth;
  final String Gallery;
  final String? placeholder;
  final String notification_update_time;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(15),topRight: Radius.circular(15))),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    addHorizontal(15),
                    Card(
                      elevation: 0,
                      // margin: EdgeInsets.only(
                      //     left: 4, right: 10, top: 20, bottom: 30),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      color: AppColors.slidercolor,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Gallery,
                            height: getSize(context).height * 0.09,
                            width: getSize(context).width * 0.21,
                          ),
                          Text(

                           placeholder?? StringConstants.PlaceholderImage,
                            style: TextStyles.body1(
                                fontSize: 7, color: AppColors.black),
                                
                          ),
                          addVertical(10)
                        ],
                      ),
                    ),
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                                text: TextSpan(
                                    text: NotificationTitle,
                                    style: TextStyles.body1(
                                        fontWeight: FontWeight.normal,
                                        color: AppColors.app_text_color,
                                        fontSize: 16),
                                    children: <TextSpan>[
                                  TextSpan(
                                    text: "By",
                                    style: TextStyles.body1(
                                        fontWeight: FontWeight.normal,
                                        color: AppColors.app_text_color,
                                        fontSize: 16),
                                  ),
                                  TextSpan(
                                      text: Writername,
                                      style: TextStyles.body1(
                                          fontWeight: FontWeight.normal,
                                          color: AppColors.error_message_color,
                                          fontSize: 16))
                                ])),
                            addVertical(10),
                            Row(
                              children: [
                                Image.asset(
                                  FavoriteImage,
                                  height: getSize(context).height * 0.02,
                                  width: getSize(context).height * 0.02,
                                ),
                                addHorizontal(5),
                                Text(likes),
                                addHorizontal(20),
                                Image.asset(
                                  timeimage,
                                  height: getSize(context).height * 0.02,
                                  width: getSize(context).height * 0.02,
                                ),
                                addHorizontal(5),
                                Text(notification_update_time)
                              ],
                            )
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
