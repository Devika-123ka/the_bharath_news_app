import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';

class DialogueBoxComponent extends StatelessWidget with BaseContextHelpers{
 DialogueBoxComponent ({super.key,required this.title,required this.subtitle,this.images});
  final String title;
  final String subtitle;
  String ?images;
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: AppColors.black.withOpacity(0.2),
    body: Center(
      child: Align(
        alignment: Alignment.center,
        child: Card(
          elevation: 0,
          color: AppColors.white,
          margin: EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusDirectional.circular(20),
          ),
          child: Column(
            children: [
              SvgPicture.asset(images??ImageConstants.sucessfullimage ,
                height: getSize(context).height*0.13,
                width: getSize(context).width*0.13,
              ),
             addVertical(15),
              Text(
                title,
                style:
                    TextStyles.body1(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Text(
                subtitle,
                style: TextStyles.body2(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    color: AppColors.sub_title_color),
                    textAlign: TextAlign.center,
              ),
              addVertical(30),
              RichText(
                        text: TextSpan(
                       text: notificationTitle,
                      style: TextStyles.body1(
                      fontWeight: FontWeight.normal,
                      color: AppColors.app_text_color,
                       fontSize: 16),
                       children: <TextSpan>[
                     TextSpan(
                           text: "By ",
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
            ],
          ) ,
        ),
      ),
    ),
  );

  }
}