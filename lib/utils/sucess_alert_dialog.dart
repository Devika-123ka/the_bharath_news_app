import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../common/constants/image_constants.dart';
import '../common/constants/app_colors.dart';
import '../common/constants/text_styles.dart';

FormData convertMapToFormData(Map<String, dynamic> payload) {
  return FormData.fromMap(payload);
}

void showSnackBarMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    backgroundColor: Theme.of(context).colorScheme.primary,
    content: Text(message, style: TextStyles.body4()),
    behavior: SnackBarBehavior.floating,
  ));
}

Future<void> successAlertDialogBox(
  BuildContext context,
  String? images,
  String title_Success,
  String subtitle_success,
  String? bottom_help,
  String? need_helps,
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
      return AlertDialog(
        backgroundColor: AppColors.white,
        actions: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              sizedbox(height: 30),
              SvgPicture.asset(
                images ?? ImageConstants.sucessfullimage,
                height: height.height * 0.13,
                width: height.width * 0.13,
              ),
              sizedbox(height: 10),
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
              sizedbox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(bottom_help ?? "",
                      style: TextStyles.body1(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      )),
                  Text(need_helps ?? "",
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

Future<void> sucessAlertPopUp(BuildContext context,
    {required title,
    required subtitle,
    String? richtext1,
    String? richText2,
    Function? backNavigtion}) {
  return showDialog(
      context: context,
      builder: (_) {
        Future.delayed(Duration(seconds: 3), () async {
          Navigator.pop(context);
          backNavigtion!();
        });
        return AlertDialog(
            actionsPadding: EdgeInsets.symmetric(horizontal: 3),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            actions: [
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.only(top: 28, bottom: 15),
                  child: Column(
                    children: [
                      SvgPicture.asset(ImageConstants.sucessimg),
                      SizedBox(
                        height: 20,
                      ),
                      Text(
                        title,
                        style: TextStyles.body1(
                            color: AppColors.searchcolor, fontSize: 17),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Text(
                        subtitle,
                        style: TextStyles.body3(
                            color: AppColors.sub_title_color.withOpacity(0.8)),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      RichText(
                        text: TextSpan(
                          text: richtext1 ?? "",
                          style: TextStyles.body4(
                              color: AppColors.app_text_color.withOpacity(0.9)),
                          children: <TextSpan>[
                            TextSpan(
                              text: richText2 ?? "",
                              style: TextStyles.body4(
                                  fontSize: 12,
                                  color: AppColors.app_primary_color),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ]);
      });
}
