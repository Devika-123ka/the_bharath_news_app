import 'package:flutter/material.dart';

import '../../../common/constants/app_colors.dart';
import '../../../core/api_mixin.dart';

class BottomUsersJudge extends StatelessWidget with BaseContextHelpers {
  const BottomUsersJudge({super.key});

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
                "Yes!", "0", AppColors.border_color, AppColors.app_text_color),
            pollsoptions("Maybe!", "0", AppColors.border_color,
                AppColors.app_text_color),
            pollsoptions("No!", '0', AppColors.app_text_color,
                AppColors.app_primary_color)
          ],
        ),
      ),
    );
  }

  Widget pollsoptions(
      String data, String number, Color? stringcolor, Color? numbercolors) {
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
