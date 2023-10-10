// import 'package:flutter/material.dart';
// import 'package:the_bharat_news_app/common/constants/app_colors.dart';
// import 'package:the_bharat_news_app/common/constants/text_styles.dart';
// import 'package:the_bharat_news_app/core/api_mixin.dart';

// class AccountSuccess extends StatelessWidget with BaseContextHelpers {
//   AccountSuccess({
//     super.key,
//     required this.title_Success,
//     required this.subtitle_scuess,
//     required this.bottom_help,
//     required this.email_help,
//     required this.images,
//   });
//   final String images;
//   final String title_Success;
//   final String subtitle_scuess;
//   final String bottom_help;
//   final String email_help;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.border_color,
//       body: Center(
//         child: Container(
//           height: getSize(context).height * 0.4,
//           width: getSize(context).width * 0.9,

//           decoration: BoxDecoration(
//               color: AppColors.app_bgcolor,
//               borderRadius: BorderRadius.circular(15)),
//           child: Column(
//             children: [
//               addVertical(30),
//               Center(child: Image.asset(images)),
//               SizedBox(
//                 height: 10,
//               ),
//               Center(
//                   child: Text(
//                 title_Success,
//                 style:
//                     TextStyles.body1(fontWeight: FontWeight.bold, fontSize: 20),
//               )),
//               Center(
//                   child: Text(
//                 subtitle_scuess,
//                 style: TextStyles.body2(
//                     fontSize: 14, fontWeight: FontWeight.normal,color: AppColors.sub_title_color),
//               )),
//               addVertical(48),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(bottom_help,
//                       style: TextStyles.body1(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 14,
//                       )),
//                   Text(email_help,
//                       style: TextStyles.body1(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 14,
//                           color: AppColors.app_primary_color))
//                 ],
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class AccountSuccess extends StatelessWidget with BaseContextHelpers {
  AccountSuccess({
    super.key,
    required this.title_Success,
    required this.subtitle_scuess,
    required this.bottom_help,
    required this.email_help,
    required this.images,
  });
  final String images;
  final String title_Success;
  final String subtitle_scuess;
  final String bottom_help;
  final String email_help;
  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.app_secondary_color,
          actions: [
            Column(
              children: [
                addVertical(30),
                Center(
                    child: Image.asset(
                  images,
                )),
                addVertical(10),
                Center(
                    child: Text(
                  title_Success,
                  style: TextStyles.body1(
                      fontWeight: FontWeight.bold, fontSize: 20),
                )),
                Center(
                    child: Text(
                  subtitle_scuess,
                  style: TextStyles.body2(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: AppColors.sub_title_color),
                )),
                addVertical(48),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(bottom_help,
                        style: TextStyles.body1(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        )),
                    Text(email_help,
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
            // Show the success dialog when the button is pressed
            _showSuccessDialog(context);
          },
          child: Text('Create Account'),
        ),
      ),
    );
  }
}
