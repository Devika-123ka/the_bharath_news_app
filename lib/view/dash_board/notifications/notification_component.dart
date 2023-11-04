import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view/widget/polls_useropinion.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/notification_viewmodel.dart';
import '../like/usersjudgescreen.dart';
import 'favorite_and_upload.dart';

class NotificationComponent extends StatelessWidget with BaseContextHelpers {
  const NotificationComponent(
      {super.key,
      required this.displayname,
      required this.message,
      required this.content,
      required this.favoriteImage,
      required this.likes,
      required this.timeImage,
      required this.gallery,
      this.placeHolder,
      required this.notification_update_time,
      required this.bottomLiftRadius,
      required this.bottomRightRadius,
      this.yescount,
      this.maybecount,
      this.nocount,
      required this.useropinionlogo,
      required this.useropininontext,
      required this.postedtime,
      required this.timeicon});
  final String displayname;
  final String message;
  final String content;
  final String favoriteImage;
  final String likes;
  final String timeImage;
  final String gallery;
  final String? placeHolder;
  final String notification_update_time;
  final Radius bottomRightRadius;
  final Radius bottomLiftRadius;
  final int ?yescount;
  final int? nocount;
  final int? maybecount;
  final String useropinionlogo;
  final String useropininontext;
  final String postedtime;
  final String timeicon;
  @override
  Widget build(BuildContext context) {
     final notificationviewmodel=Provider.of<NotificationViewModel>(context);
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
                          placeholder: (context, url) => Center(
                              child: const CircularProgressIndicator(
                            color: AppColors.app_primary_color,
                          )),
                          errorWidget: (context, url, error) => new Image.asset(
                            ImageConstants.loaderimage,
                            width: 0.3,
                            fit: BoxFit.fitHeight,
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
                          displayname,
                          style: TextStyles.body1(
                              fontWeight: FontWeight.normal,
                              color: AppColors.error_message_color,
                              fontSize: 16),
                        ),
                        Text(  
                          message,
                          style: TextStyles.body1(
                              fontWeight: FontWeight.normal,
                              color: AppColors.app_text_color,
                              fontSize: 16),
                        ),
                        Text(  
                          content,
                           maxLines: 1,
                          style: TextStyles.body1(
                              fontWeight: FontWeight.normal,
                              color: AppColors.border_color,
                              fontSize: 16),
                        ),                       
                        addVertical(10),
                       /* Row(
                          children: notificationviewmodel.notificationList.map((e) => e.newsPost?.feedType=="Poll"?
                           FavoriteAndTime(
                              favoriteImage: favoriteImage,
                              likes: likes,
                              timeImage: timeImage,
                              notification_update_time: notification_update_time,
                            ):PollUserOpinionComponent(useropinionlogo: useropinionlogo, 
                            useropininontext: useropininontext,
                             postedtime: postedtime,
                              timeicon: timeicon)
                          ).toList(),
                           
                          
                        ),*/
                        addVertical(10)
                      ],
                    ),
                  ),
                ],
              ),
            ),
           /* Column(children:
            notificationviewmodel.notificationList.map((e) => e.newsPost?.feedType=='Poll'?                                                        
            BottomUsersJudge(nostringscolor:e.newsPost?.isNoVote==true?AppColors.app_primary_color:AppColors.border_color,
            nonumberscolor:e.newsPost?.isNoVote==true?AppColors.app_primary_color:AppColors.app_text_color,
            maybenumberscolor:e.newsPost?.isMayBeVote==true?AppColors.app_primary_color:AppColors.app_text_color,
            maybestringscolor:e.newsPost?.isMayBeVote==true?AppColors.app_primary_color:AppColors.border_color,
            yesnumberscolor:e.newsPost?.isYesVote==true?AppColors.app_primary_color:AppColors.app_text_color,
            yesstringscolor:e.newsPost?.isYesVote==true?AppColors.app_primary_color:AppColors.border_color,
            yescount:yescount??0,
            nocount:nocount??0,
            maybecount: maybecount??0,):SizedBox()
            ).toList(),
            ) */         
          ],
        ),     
      ),   
    );
  }
}
