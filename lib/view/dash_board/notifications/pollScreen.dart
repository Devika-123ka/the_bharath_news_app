import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';

class PollScreen extends StatelessWidget with BaseContextHelpers {
  const PollScreen({
    super.key,
    required this.NotificationTitle,
    required this.Writername,
    required this.FavoriteImage,
    required this.likes,
    required this.timeimage,
    required this.times,
    required this.Gallery,
  });
  final String NotificationTitle;

  final String Writername;
  final String FavoriteImage;
  final String likes;
  final String timeimage;

  final String times;
  final String Gallery;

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
              addVertical(15),
              Row(
                children: [
                  //addHorizontal(15),
                  Card(
                    margin: EdgeInsets.all(10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Card(
                          
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                          child: Image.asset(
                            gallery,
                            fit: BoxFit.fill,
                            width: getSize(context).width * 0.22,
                            height: getSize(context).height * 0.13,
                          ),
                        ),
                      ],
                    ),
                  ),
                 // addHorizontal(10),
                  Flexible(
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
                        Row(
                          children: [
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
                            addHorizontal(40)
                          ],
                        ),
                        addVertical(20),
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
                              Text(
                                likes,
                                style: TextStyles.body1(),
                              ),
                              addHorizontal(30),
                              Image.asset(
                                timeImage,
                                height: getSize(context).height * 0.02,
                                width: getSize(context).height * 0.02,
                              ),
                              addHorizontal(5),
                              Text(
                                Notification_update_time,
                                style: TextStyles.body1(),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              addVertical(20),
              Container(
                height: getSize(context).height * 0.08,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: AppColors.slidercolor.withOpacity(0.5),
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20))),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      pollsoptions("Yes", "25", AppColors.border_color,
                          AppColors.app_text_color),
                      pollsoptions("Matbe!", "28", AppColors.border_color,
                          AppColors.app_text_color),
                      pollsoptions("No!", '34', AppColors.app_primary_color,
                          AppColors.app_primary_color)
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget pollsoptions(
      String data, String number, Color stringcolor, Color numbercolors) {
    return Row(
      children: [
        Text(data,
            style: TextStyles.caption2(
                fontWeight: FontWeight.normal,
                color: stringcolor,
                fontSize: 16)),
        addHorizontal(10),
        Text(number,
            style: TextStyles.caption2(
                fontWeight: FontWeight.bold, color: numbercolors, fontSize: 16))
      ],
    );
  }
}
