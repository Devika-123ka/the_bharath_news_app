import 'package:flutter/material.dart';

import '../../../common/constants/app_colors.dart';
import '../../../core/api_mixin.dart';

class BottomUsersJudge extends StatelessWidget with BaseContextHelpers {
  const BottomUsersJudge({super.key,
  required this.stringscolor,
  required this.numberscolor,
  required this.yescount,
  required this.maybecount,
  required this.nocount});
final Color stringscolor;
final Color numberscolor;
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
                data: "Yes!", number: yescount, ),
            pollsoptions(data: "Maybe!", number: maybecount,),
            pollsoptions(data:"No!" , number: nocount,stringcolor: stringscolor,numbercolors: numberscolor
               )
          ],
        ),
      ),
    );
  }

  Widget pollsoptions(
      {required data, required number, Color? stringcolor, Color? numbercolors}) {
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
        Text(number,
            style: TextStyle(color: numbercolors ?? AppColors.app_text_color)),
      ],
    );
  }
}
