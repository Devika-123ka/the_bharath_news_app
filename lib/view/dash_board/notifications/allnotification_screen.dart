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
      child: Container(
        width: getSize(context).width * 0.85,
        height: getSize(context).height * 0.16,
        child: Column(
          children: [
            addVertical(15),
            Row(
              children: [
                addHorizontal(15),
                Container(
                  height: getSize(context).height * 0.12,
                  width: getSize(context).width * 0.2,
                  decoration: BoxDecoration(
                      color: AppColors.slidercolor,
                      borderRadius: BorderRadius.circular(15)),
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
                addHorizontal(10),
                Flexible(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                       Text(
                          NotificationTitle,
                          style: TextStyles.body1(
                              fontWeight: FontWeight.normal,
                              color: AppColors.black,
                              fontSize: 16),
                        ),
                      
                      Row(
                        children: [
                          Text("By",
                              style: TextStyles.body1(
                                  fontWeight: FontWeight.normal,
                                  color: AppColors.black,
                                  fontSize: 16)),
                          addHorizontal(5),
                          Text(writername,
                              style: TextStyles.body1(
                                  fontWeight: FontWeight.normal,
                                  color: AppColors.error_message_color,
                                  fontSize: 16)),
                          addHorizontal(120)
                         
                        ],
                      ),
                      addVertical(20),
                      Container(
                        color: AppColors.white,
                        height: getSize(context).height*0.02,
                        width: getSize(context).width*0.1,
                        child: Row(
                          children: [
                            Image.asset(
                              favoriteImage,
                              height: 20,
                              width: 20,
                            ),
                            addHorizontal(5),
                            Text(likes),
                            addHorizontal(95),
                            Image.asset(
                              timeImage,
                              height: 20,
                              width: 20,
                            ),
                            addHorizontal(5),
                            Text(Notification_update_time)
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(30)),
      ),
    );
  }
}
