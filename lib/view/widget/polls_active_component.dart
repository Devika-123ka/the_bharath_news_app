import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../view_model/all_feeds_viewmodel.dart';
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
      required this.activenocount});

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
  @override
  Widget build(BuildContext context) {
    final allFeedViewModel = Provider.of<AllFeedsViewModel>(context);
    return Padding(
      padding: EdgeInsets.symmetric(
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
                    color: AppColors.white,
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
                          errorWidget: (context, url, error) => new Image.asset(
                            ImageConstants.logo,
                             width: 0.3,
                            fit: BoxFit.cover,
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
        Column(
              children: allFeedViewModel.pollsActiveList.map((e) => e.feedType=="Poll"?
              BottomUsersJudge(nostringscolor:e.isNoVote==true? AppColors.app_primary_color:AppColors.border_color,
                nonumberscolor:e.isNoVote==true? AppColors.app_primary_color:AppColors.app_text_color ,
                maybenumberscolor: e.isMayBeVote==true? AppColors.app_primary_color:AppColors.app_text_color ,
                maybestringscolor: e.isMayBeVote==true? AppColors.app_primary_color:AppColors.border_color ,
                yesnumberscolor: e.isYesVote==true? AppColors.app_primary_color:AppColors.app_text_color ,
                yesstringscolor: e.isYesVote==true? AppColors.app_primary_color:AppColors.border_color  ,
                yescount: activeyescount,
                nocount: activenocount,
                maybecount: activemaybecount,):SizedBox()
              ,).toList(),
                
              
            ),
          ],
        ),
      ),

    );
  }
}
