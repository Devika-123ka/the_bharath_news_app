import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

import '../../common/constants/image_constants.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';

class DialogueBoxComponent extends StatelessWidget with BaseContextHelpers{
 DialogueBoxComponent ({super.key,required this.title,required this.subtitle,required this.images,this.richText2,this.richtext1});
  final String title;
  final String subtitle;
  String images;
  final String ?richtext1;
  final String ?richText2;
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: AppColors.black.withOpacity(0.5),
    body: Center(
      child: Align(
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Card(
            elevation: 0,
            color: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusDirectional.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50,vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  addVertical(20),
                  SvgPicture.asset(images??ImageConstants.sucessfullimage ,
                    height: getSize(context).height*0.09,
                    width: getSize(context).width*0.09,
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
                                      text: richtext1??"",
                                      style: TextStyles.body4(color: AppColors.app_text_color.withOpacity(0.9)),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: richText2??"",
                                          style: TextStyles.body4(
                                              fontSize: 12,
                                              color: AppColors.app_primary_color),
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                ],
              ),
            ) ,
          ),
        ),
      ),
    ),
  );

  }
}