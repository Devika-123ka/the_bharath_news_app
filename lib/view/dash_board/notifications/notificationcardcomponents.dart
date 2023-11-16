import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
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
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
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
        child: Padding(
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
                          child: const CircularProgressIndicator(
                        color: AppColors.app_primary_color,
                      )),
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
                    FavoriteAndTime(
                      favoriteImage: favoriteImage,
                      likes: likes,
                      timeImage: timeImage,
                      notification_update_time: notification_update_time,
                    ),
                    addVertical(10)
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
