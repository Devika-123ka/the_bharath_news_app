import 'package:flutter/material.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';

class AllNotificationScreen extends StatelessWidget with BaseContextHelpers {
  const AllNotificationScreen({
    super.key,
    required this.NotificationTitle,
    required this.Writername,
    required this.FavoriteImage,
    required this.likes,
    required this.timeimage,
    required this.times,
    required this.Gallery,
    required this.placeholder,
  });
  final String NotificationTitle;

  final String Writername;
  final String FavoriteImage;
  final String likes;
  final String timeimage;

  final String times;
  final String Gallery;
  final String placeholder;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        addVertical(40),
        cards(NotificationTitle, Writername, FavoriteImage, likes, timeimage,
            times, Gallery, context),
        addVertical(15),
        cards(NotificationTitle, Writername, FavoriteImage, likes, timeimage,
            times, Gallery, context),
        addVertical(15),
        cards(NotificationTitle, Writername, FavoriteImage, likes, timeimage,
            times, Gallery, context),
        addVertical(15),
        cards(NotificationTitle, Writername, FavoriteImage, likes, timeimage,
            times, Gallery, context),
        addVertical(15),
        cards(NotificationTitle, Writername, FavoriteImage, likes, timeimage,
            times, Gallery, context),
        addVertical(15),
        cards(NotificationTitle, Writername, FavoriteImage, likes, timeimage,
            times, Gallery, context),
        addVertical(15),
        cards(NotificationTitle, Writername, FavoriteImage, likes, timeimage,
            times, Gallery, context),
      ],
    );
  }

  Widget cards(
      String NotificationTitle,
      String writername,
      var favoriteImage,
      String likes,
      var timeImage,
      String Notification_update_time,
      var gallery,
      BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    addHorizontal(15),
                    Card(
                      margin: EdgeInsets.only(left: 4,right: 10),
                       shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      color: AppColors.slidercolor,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              gallery,
                            ),
                            Text(
                              StringConstants.PlaceholderImage,
                              style: TextStyles.body1(
                                  fontSize: 7, color: AppColors.black),
                            )
                          ],
                        ),
                      ),
                    ),
                  //  addHorizontal(10),
                    
                    Flexible(
                      
                      child: Padding(
                        padding: const EdgeInsets.only(top:15),
                        child: Column(
                      
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              NotificationTitle,
                              style: TextStyles.body1(
                                  fontWeight: FontWeight.normal,
                                  color: AppColors.app_text_color,
                                  fontSize: 16),
                            ),
                           // addHorizontal(30),
                            Row(
                              children: [
                                 addHorizontal(5),
                                Text("By",
                                    style: TextStyles.body1(
                                        fontWeight: FontWeight.normal,
                                        color: AppColors.app_text_color,
                                        fontSize: 16)),
                                addHorizontal(5),
                                Text(writername,
                                    style: TextStyles.body1(
                                        fontWeight: FontWeight.normal,
                                        color: AppColors.error_message_color,
                                        fontSize: 16)),
                                //addHorizontal(50)
                              ],
                            ),
                            addVertical(10),
                            Card(
                              color: AppColors.white,
                              elevation: 0,
                              child: Row(
                                children: [
                                  Image.asset(
                                    favoriteImage,
                                    height: getSize(context).height * 0.02,
                                    width: getSize(context).height * 0.02,
                                  ),
                                  addHorizontal(5),
                                  Text(likes),
                                  addHorizontal(30),
                                  Image.asset(
                                    timeImage,
                                    height: getSize(context).height * 0.02,
                                    width: getSize(context).height * 0.02,
                                  ),
                                  addHorizontal(5),
                                  Text(Notification_update_time)
                                ],
                              ),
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
