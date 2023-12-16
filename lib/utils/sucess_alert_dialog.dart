import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../common/constants/route_constant.dart';
import '../common/constants/image_constants.dart';
import '../common/constants/app_colors.dart';
import '../common/constants/text_styles.dart';
import '../data/local_storage.dart';

FormData convertMapToFormData(Map<String, dynamic> payload) {
  return FormData.fromMap(payload);
}

void showSnackBarMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    duration: Duration(seconds: 1),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
    dismissDirection: DismissDirection.up,
    margin: EdgeInsets.only(
        bottom: MediaQuery.of(context).size.height - 180, left: 10, right: 10),
    backgroundColor: AppColors.app_primary_color,
    content: Center(
        child: Text(message, style: TextStyles.body2(color: AppColors.white))),
    behavior: SnackBarBehavior.floating,
  ));
}

Future<void> sucessAlertPopUp(BuildContext context,
    {required title,
    required subtitle,
    required bool isBackAction,
    String? richtext1,
    String? richText2,
    Function? backNavigtion}) {
  return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) {
        Future.delayed(Duration(milliseconds: 400), () async {
          Navigator.pop(context);
          isBackAction ? backNavigtion!() : null;
        });
        return AlertDialog(
            actionsPadding: EdgeInsets.symmetric(horizontal: 3),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            actions: [
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 28,
                    bottom: 15,
                  ),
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

Future<void> deleteSucessAlertPopUp(
  BuildContext context, {
  required title,
  required subtitle,
  String? richtext1,
  String? richText2,
}) {
  return showDialog(
      context: context,
      //barrierDismissible: false,
      builder: (_) {
        Future.delayed(Duration(seconds: 2), () async {
          await LocalStorageClass.setAuthenticate(false);
          Navigator.pushNamedAndRemoveUntil(
              context, RouteList.loginScreen, (route) => false);
        });
        return AlertDialog(
            actionsPadding: EdgeInsets.symmetric(horizontal: 3),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            actions: [
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 28, bottom: 15, left: 12, right: 12),
                  child: Column(
                    children: [
                      SvgPicture.asset(ImageConstants.sucessimg),
                      SizedBox(
                        height: 20,
                      ),
                      Text(
                        title,
                        maxLines: 1,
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
