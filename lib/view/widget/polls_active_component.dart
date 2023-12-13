import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../common/constants/string_constants.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';
import '../dash_board/like/usersjudgescreen.dart';

class PollsAciveComponent extends StatelessWidget with BaseContextHelpers {
  const PollsAciveComponent(
      {super.key,
      required this.notificationTitle,
      required this.writerName,
      required this.favoriteImage,
      required this.like,
      required this.timeImage,
      required this.gallery,
      required this.notification_update_time,
      required this.bottomLiftRadius,
      required this.bottomRightRadius,
      required this.activeyescount,
      required this.activemaybecount,
      required this.activenocount,
      this.votetype});

  final String notificationTitle;
  final String writerName;
  final String favoriteImage;
  final String like;
  final String timeImage;
  final String gallery;
  final String notification_update_time;
  final Radius bottomRightRadius;
  final Radius bottomLiftRadius;
  final int activeyescount;
  final int activenocount;
  final int activemaybecount;
  final String? votetype;
  @override
  Widget build(BuildContext context) {
    return Card(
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
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  color: AppColors.app_bgcolor,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: SizedBox(
                      height: getSize(context).height * 0.14,
                      width: getSize(context).width * 0.23,
                      child: CachedNetworkImage(
                        fit: BoxFit.fitHeight,
                        imageUrl: gallery,
                        placeholder: (context, url) => Center(
                            child: const CupertinoActivityIndicator(
                                color: AppColors.app_primary_color)),
                        errorWidget: (context, url, error) => Padding(
                          padding: const EdgeInsets.all(12),
                          child: new SvgPicture.asset(
                            ImageConstants.noimage,
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                addHorizontal(8),
                Flexible(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        maxLines: 2,
                        notificationTitle,
                        style: TextStyles.body1(
                            fontWeight: FontWeight.normal,
                            color: AppColors.app_text_color,
                            fontSize: 16),
                      ),
                      RichText(
                          text: TextSpan(children: [
                        TextSpan(
                          text: StringConstants.by.t(context),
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
                          Image.asset(
                            timeImage,
                            height: getSize(context).height * 0.02,
                            width: getSize(context).height * 0.02,
                          ),
                          addHorizontal(8),
                          Text(notification_update_time),
                          Spacer(),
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
              ],
            ),
          ),
          BottomUsersJudge(
            nostringscolor: votetype == 'No'
                ? AppColors.app_primary_color
                : AppColors.border_color,
            nonumberscolor: votetype == 'No'
                ? AppColors.app_primary_color
                : AppColors.app_text_color,
            yesstringscolor: votetype == 'Yes'
                ? AppColors.app_primary_color
                : AppColors.border_color,
            yesnumberscolor: votetype == 'Yes'
                ? AppColors.app_primary_color
                : AppColors.app_text_color,
            maybestringscolor: votetype == 'Maybe'
                ? AppColors.app_primary_color
                : AppColors.border_color,
            maybenumberscolor: votetype == 'Maybe'
                ? AppColors.app_primary_color
                : AppColors.app_text_color,
            yescount: activeyescount,
            nocount: activenocount,
            maybecount: activemaybecount,
          ),
        ],
      ),
    );
  }
}
