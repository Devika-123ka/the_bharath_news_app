import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../common/constants/string_constants.dart';
import '../../common/extenstions/string_extenstions.dart';
import 'polls_useropinion.dart';
import '../../core/api_mixin.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';
import '../dash_board/like/usersjudgescreen.dart';

class PollsComponent extends StatelessWidget with BaseContextHelpers {
  const PollsComponent(
      {super.key,
      required this.pollTitle,
      required this.writerName,
      required this.postedtime,
      required this.gallery,
      required this.activeyescount,
      required this.activemaybecount,
      required this.activenocount,
      required this.voteType});

  final String pollTitle;
  final String writerName;
  final String postedtime;
  final String gallery;
  final int activeyescount;
  final int activenocount;
  final int activemaybecount;
  final String voteType;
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
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20))),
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
                          pollTitle,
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
                        PollUserOpinionComponent(
                          useropinionlogo: voteType == 'Yes'
                              ? ImageConstants.yes
                              : voteType == 'Maybe'
                                  ? ImageConstants.maybe
                                  : ImageConstants.no,
                          useropininontext: voteType == 'Yes'
                              ? StringConstants.Yes.t(context)
                              : voteType == 'Maybe'
                                  ? StringConstants.Maybe.t(context)
                                  : StringConstants.No.t(context),
                          timeicon: ImageConstants.clockpng,
                          postedtime: postedtime,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            BottomUsersJudge(
              nostringscolor: voteType == "No"
                  ? AppColors.app_primary_color
                  : AppColors.border_color,
              nonumberscolor: voteType == "No"
                  ? AppColors.app_primary_color
                  : AppColors.app_text_color,
              maybenumberscolor: voteType == "Maybe"
                  ? AppColors.app_primary_color
                  : AppColors.app_text_color,
              maybestringscolor: voteType == "Maybe"
                  ? AppColors.app_primary_color
                  : AppColors.border_color,
              yesnumberscolor: voteType == "Yes"
                  ? AppColors.app_primary_color
                  : AppColors.app_text_color,
              yesstringscolor: voteType == "Yes"
                  ? AppColors.app_primary_color
                  : AppColors.border_color,
              yescount: activeyescount,
              nocount: activenocount,
              maybecount: activemaybecount,
            )
          ],
        ),
      ),
    );
  }
}
