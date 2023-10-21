import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../common/constants/app_colors.dart';
import '../common/constants/text_styles.dart';

FormData convertMapToFormData(Map<String, dynamic> payload) {
  return FormData.fromMap(payload);
}

void showSnackBarMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    backgroundColor: Theme.of(context).colorScheme.primary,
    content: Text(
      message,
      style: TextStyles.body4()
    ),
    behavior: SnackBarBehavior.floating,
  ));
}

Future<void> successAlertDialogBox(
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
      Widget sizedbox({double? height, double? width}) {
        return SizedBox(height: height, width: width);
      }

      final height = MediaQuery.of(context).size;
      final width=MediaQuery.of(context).size.width*0.3;
      return AlertDialog(
        backgroundColor: AppColors.white,
        actions: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              sizedbox(height: 30,width: width),
              SvgPicture.asset(images,
                height: height.height * 0.13,
                width: height.width * 0.13,
              ),
              sizedbox(height: 10,width: width),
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
                    textAlign: TextAlign.center,
              ),
              sizedbox(height: 48,width: width),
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

