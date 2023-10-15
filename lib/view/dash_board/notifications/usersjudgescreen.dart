import 'package:flutter/material.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';

class BottomUsersJudge extends StatelessWidget with BaseContextHelpers {
  const BottomUsersJudge({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Container(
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
              pollsoptions("Yes", "25", AppColors.border_color,
                  AppColors.app_text_color),
              pollsoptions("Matbe!", "28", AppColors.border_color,
                  AppColors.app_text_color),
              pollsoptions("No!", '34', AppColors.app_primary_color,
                  AppColors.app_primary_color)
            ],
          ),
        ),
      ),
    );
  }

  Widget pollsoptions(
      String data, String number, Color stringcolor, Color numbercolors) {
    return Row(
      children: [
        Text(data,
            style: TextStyles.caption2(
                fontWeight: FontWeight.normal,
                color: stringcolor,
                fontSize: 16)),
        addHorizontal(10),
        Text(number,
            style: TextStyles.caption2(
                fontWeight: FontWeight.bold, color: numbercolors, fontSize: 16)),
      ],
    );
  }
}
