import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../core/api_mixin.dart';

class BottomUsersJudge extends StatelessWidget with BaseContextHelpers {
  const BottomUsersJudge({super.key,
   this.nostringscolor,
  required this.nonumberscolor,
   this.yesstringscolor,
  required this.yesnumberscolor,
   this.maybestringscolor,
  required this.maybenumberscolor,
  required this.yescount,
  required this.maybecount,
  required this.nocount});
final Color ?nostringscolor;
final Color nonumberscolor;
final Color? maybestringscolor;
final Color maybenumberscolor;
final Color? yesstringscolor;
final Color yesnumberscolor;
final int yescount;
final int nocount;
final int maybecount;
  @override
  Widget build(BuildContext context) {

    return Container(
      height: getSize(context).height * 0.08,
      width: getSize(context).width * 0.9,
      decoration: BoxDecoration(
          color: AppColors.slidercolor.withOpacity(0.5),
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(17),
              bottomRight: Radius.circular(17))),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            pollsoptions(
                data: StringConstants.Yes.t(context), number: yescount,stringcolor:yesstringscolor,numbercolors:yesnumberscolor   ),
            pollsoptions(data: StringConstants.Maybe.t(context), number: maybecount,stringcolor: maybestringscolor,numbercolors:maybenumberscolor),
            pollsoptions(data:StringConstants.No.t(context) , number: nocount,stringcolor: nostringscolor,numbercolors: nonumberscolor
               )
          ],
        ),
      ),
    );
  }

  Widget pollsoptions(
      {required data, required int number, Color? stringcolor, Color? numbercolors}) {
    return Row(
      children: [
        Text(
          data,
          style: TextStyle(
              color: stringcolor ?? AppColors.border_color,
              fontSize: 16,
              fontWeight: FontWeight.w500),
        ),
        addHorizontal(10),
        Text("${number}",
            style: TextStyle(color: numbercolors ?? AppColors.app_text_color)),
      ],
    );
  }
}
