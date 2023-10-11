import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';

class FeedWriterName extends StatelessWidget with BaseContextHelpers{
  const FeedWriterName({super.key,required this.feedwritername});
  final String feedwritername;
  @override
  Widget build(BuildContext context) {
   return Padding(
     padding: const EdgeInsets.symmetric(horizontal: 20),
     child: Row(
      children: [
       Container(
        width: (getSize(context).width*0.1+20),
        height: (getSize(context).height*0.02+3),
        decoration: BoxDecoration(
          color: AppColors.border_color,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Text('Post by',style: TextStyles.caption2(color: AppColors.app_text_color),textAlign: TextAlign.center,),
       ),
       addHorizontal(10),
       Text(feedwritername,style: TextStyles.caption2(color: AppColors.app_text_color),)
      
      ],
     ),
   );
  }
}