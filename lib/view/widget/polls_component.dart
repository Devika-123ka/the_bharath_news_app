import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/view/widget/polls_useropinion.dart';
import '../../core/api_mixin.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';
import '../dash_board/like/usersjudgescreen.dart';

class PollsComponent extends StatelessWidget with BaseContextHelpers {
  const PollsComponent(
      {super.key,
      required this.gallery,
      this.placeHolder,
      required this.bottomLiftRadius,
      required this.bottomRightRadius,
      required this.activeyescount,
      required this.activemaybecount,
      required this.activenocount,
      required this.polldisplayname,
      required this.pollmessage,
      required this.pollcontent,
      required this.useropinionlogo,
      required this.useropininontext,
      required this.postedtime,
      required this.timeicon});

  final String gallery;
  final String? placeHolder;
  final Radius bottomRightRadius;
  final Radius bottomLiftRadius;
  final int activeyescount;
  final int activenocount;
  final int activemaybecount;
  final String polldisplayname;
  final String pollmessage;
  final String pollcontent;
  final String useropinionlogo;
  final String useropininontext;
  final String postedtime;
  final String timeicon;
  @override
  Widget build(BuildContext context) {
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
                            ImageConstants.loaderimage,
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
                      polldisplayname,
                      style: TextStyles.body1(
                          fontWeight: FontWeight.normal,
                          color: AppColors.error_message_color,
                          fontSize: 16),
                    ),
                    Text(  
                      pollmessage,
                      style: TextStyles.body1(
                          fontWeight: FontWeight.normal,
                          color: AppColors.app_text_color,
                          fontSize: 16),
                    ),
                    Text(  
                      pollcontent,
                       maxLines: 1,
                      style: TextStyles.body1(
                          fontWeight: FontWeight.normal,
                          color: AppColors.border_color,
                          fontSize: 16),
                    ),
                     addVertical(10),
                       PollUserOpinionComponent(useropinionlogo: useropinionlogo,
                        useropininontext: useropininontext,
                         postedtime: postedtime,
                          timeicon: timeicon)
                      ],
                    ),
                  ),
                ],
              ),
            ),
            BottomUsersJudge(nostringscolor: AppColors.border_color,
            nonumberscolor:AppColors.app_text_color,
            maybenumberscolor: AppColors.app_text_color,
            maybestringscolor:AppColors.border_color ,
            yesnumberscolor: AppColors.app_text_color,
            yesstringscolor: AppColors.border_color,
            yescount: activeyescount,
            nocount: activenocount,
            maybecount: activemaybecount,),
          ],
        ),
      ),

    );
  }
}
