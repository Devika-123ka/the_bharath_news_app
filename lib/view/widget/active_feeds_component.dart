import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';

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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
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
          padding: const EdgeInsets.all(8.0),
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
                      placeholder: (context, url) =>
                          Center(child: const CircularProgressIndicator(color: AppColors.app_primary_color)),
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
              addHorizontal(10),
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
                        isLike==true
                            ? Icon(
                                Icons.favorite,
                                color: AppColors.app_primary_color,
                                size: getSize(context).height* 0.028,
                                
                              )
                            : Icon(
                                Icons.favorite_outline_outlined,
                                color: AppColors.app_text_color,
                                size: getSize(context).height * 0.028,
                              ),
                        addHorizontal(1),
                        Text(like),
                        Spacer(),
                        Image.asset(
                          timeImage,
                          height: getSize(context).height * 0.02,
                          width: getSize(context).height * 0.02,
                        ),
                        addHorizontal(1),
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
            ],
          ),
        ),
      ),
    );
  }
}
