import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';

class FeedContent extends StatelessWidget with BaseContextHelpers{
  const FeedContent({super.key,required this.feedmaintitle,required this.feedsubcontent});
  final String feedmaintitle;
  final String feedsubcontent;
  @override
  Widget build(BuildContext context) {
   return Padding(
     padding: const EdgeInsets.symmetric(horizontal: 20),
     child: Column(
      children: [
        Text(feedmaintitle,style: TextStyles.body2(fontWeight: FontWeight.bold,color: AppColors.black),),
        addVertical(20),
        Text(feedsubcontent,style: TextStyles.body2(color:Colors.black87,fontWeight: FontWeight.w300),)
      ],
     ),
   );
  }
}