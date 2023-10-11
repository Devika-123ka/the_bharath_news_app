import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';

Future<void> successAleartBox(
  BuildContext context,
  String images,
  String title_Success,
  String subtitle_success,
  String bottom_help,
  String need_helps,
) {
  return showDialog(
    context: context,
    builder: (
      BuildContext context,
    ) {
      Widget sizedbox(var height) {
        return SizedBox(height:height);
      }

      return AlertDialog(
        backgroundColor: AppColors.white,
        actions: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 30,
              ),
              SvgPicture.asset(
                ImageConstants.sucessfullimage,
                height: getSize(context).height * 0.13,
                width: getSize(context).width * 0.13,
              ),
              addVertical(10),
              Text(
                title_Success,
                style:
                    TextStyles.body1(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Text(
                subtitle_success,
                style: TextStyles.body2(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    color: AppColors.sub_title_color),
              ),
              addVertical(48),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(bottom_help,
                      style: TextStyles.body1(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      )),
                  Text(need_helps,
                      style: TextStyles.body1(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: AppColors.app_primary_color))
                ],
              )
            ],
          ),
        ],
      );
    },
  );
}
