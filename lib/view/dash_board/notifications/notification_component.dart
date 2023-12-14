import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import '../like/usersjudgescreen.dart';
import 'favorite_and_upload.dart';

class NotificationComponent extends StatelessWidget with BaseContextHelpers {
  const NotificationComponent(
      {super.key,
      required this.displayname,
      required this.message,
      required this.content,
      required this.likes,
      required this.gallery,
      this.placeHolder,
      this.yescount,
      this.maybecount,
      this.nocount,
      required this.isnovote,
      required this.feedtype,
      required this.notification_update_time,
      required this.isyesvote,
      required this.ismaybevote
});
  final String displayname;
  final String message;
  final String content;
  final String likes;
  final String gallery;
  final String? placeHolder;
  final int ?yescount;
  final int? nocount;
  final int? maybecount;
  final int isyesvote;
  final int ismaybevote;
  final int isnovote;
  final String feedtype;
  final String notification_update_time;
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
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),)),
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
                            color: AppColors.app_primary_color,
                          )),
                          errorWidget: (context, url, error) => Padding(
                            padding: const EdgeInsets.all(10),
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
                        message==''?Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                      maxLines: 2,
                      content,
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
                          text: displayname,
                          style: TextStyles.body1(
                              fontWeight: FontWeight.normal,
                              color: AppColors.error_message_color,
                              fontSize: 16))
                    ])),          
                          ],
                        ):
                        Column(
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
                          ],
                        ),
                        addVertical(10),
                              FavoriteAndTime(
                              favoriteImage:feedtype=="Feed"? ImageConstants.colorlike:isyesvote != 0
                              ? ImageConstants.yes
                              :  ismaybevote!= 0
                                  ? ImageConstants.maybe
                                  :isnovote!=0 ? ImageConstants.no:ImageConstants.checkcircle,
                              likes:feedtype=="Feed"? likes: isyesvote !=0 
                              ? StringConstants.Yes.t(context)
                              :  ismaybevote!=0 
                                  ? StringConstants.Maybe.t(context)
                                  :isnovote!=0 ? StringConstants.No.t(context):StringConstants.nOVOTES.t(context),
                              notification_update_time: notification_update_time,
                              ),                  
                        addVertical(10)
                      ],
                    ),
                  ),
                ],
              ),
            ),
            feedtype=="Poll"?                                                                    
            BottomUsersJudge(nostringscolor:AppColors.border_color,
            nonumberscolor:AppColors.app_text_color,
            maybenumberscolor:AppColors.app_text_color,
            maybestringscolor:AppColors.border_color,
            yesnumberscolor:AppColors.app_text_color,
            yesstringscolor:AppColors.border_color,
            yescount:yescount??0,
            nocount:nocount??0,
            maybecount: maybecount??0,):SizedBox()            
          ],
        ),     
      ),   
    );
  }
}
