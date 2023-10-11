import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';

class AccountSuccess extends StatelessWidget with BaseContextHelpers {
  AccountSuccess({
    super.key,
    required this.title_Success,
    required this.subtitle_success,
    required this.bottom_help,
    required this.need_helps,
    required this.images,
  });
  final String images;
  final String title_Success;
  final String subtitle_success;
  final String bottom_help;
  final String need_helps;
  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.white,
          actions: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                addVertical(30),
                SvgPicture.asset(ImageConstants.sucessfullimage
                    
                    ),
                addVertical(10),
                Text(
                  title_Success,
                  style: TextStyles.body1(
                      fontWeight: FontWeight.bold, fontSize: 20),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            _showSuccessDialog(context);
          },
          child: Text('Create Account'),
        ),
      ),
    );
  }
}
