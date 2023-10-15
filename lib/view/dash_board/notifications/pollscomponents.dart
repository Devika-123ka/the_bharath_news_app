// import 'package:flutter/material.dart';
// //import 'usersjudgescreen.dart';
// import '../../../core/api_mixin.dart';

// import '../../../common/constants/app_colors.dart';
// import '../../../common/constants/text_styles.dart';

// class pollsComponents extends StatelessWidget with BaseContextHelpers {
//   const pollsComponents({
//     super.key,
//     required this.NotificationTitle,
//     required this.Writername,
//     required this.FavoriteImage,
//     required this.likes,
//     required this.timeimage,
//     required this.Notification_update_time,
//     required this.Gallery,
//   });
//   final String NotificationTitle;

//   final String Writername;
//   final String FavoriteImage;
//   final String likes;
//   final String timeimage;

//   final String Notification_update_time;
//   final String Gallery;
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(
//           horizontal: 15,
//         ),
//         child: Card(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//           child: Column(
//             children: [
//               addVertical(15),
//               Row(
//                 children: [
//                   Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Card(
//                         margin: EdgeInsets.only(right: 5, left: 20),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(20)),
//                         child: Image.asset(
//                           Gallery,
//                           fit: BoxFit.cover,
//                           width: getSize(context).width * 0.22,
//                           height: getSize(context).height * 0.13,
//                         ),
//                       ),
//                     ],
//                   ),
//                   addHorizontal(5),
//                   Flexible(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           NotificationTitle,
//                           style: TextStyles.body1(
//                               fontWeight: FontWeight.normal,
//                               color: AppColors.app_text_color,
//                               fontSize: 16),
//                         ),
//                         Row(
//                           children: [
//                             addHorizontal(5),
//                             Text("By",
//                                 style: TextStyles.body1(
//                                     fontWeight: FontWeight.normal,
//                                     color: AppColors.app_text_color,
//                                     fontSize: 16)),
//                             addHorizontal(5),
//                             Text(Writername,
//                                 style: TextStyles.body1(
//                                     fontWeight: FontWeight.normal,
//                                     color: AppColors.error_message_color,
//                                     fontSize: 16)),
//                             addHorizontal(35)
//                           ],
//                         ),
//                         addVertical(35),
//                         Card(
//                           color: AppColors.white,
//                           elevation: 0,
//                           child: Row(
//                             children: [
//                               Image.asset(
//                                 FavoriteImage,
//                                 height: getSize(context).height * 0.02,
//                                 width: getSize(context).height * 0.02,
//                               ),
//                               addHorizontal(5),
//                               Text(
//                                 likes,
//                                 style: TextStyles.body1(),
//                               ),
//                               addHorizontal(30),
//                               Image.asset(
//                                 timeimage,
//                                 height: getSize(context).height * 0.02,
//                                 width: getSize(context).height * 0.02,
//                               ),
//                               addHorizontal(5),
//                               Text(
//                                 Notification_update_time,
//                                 style: TextStyles.body1(),
//                               )
//                             ],
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               // addVertical(20),
//               // BottomUsersJudge(),
//               Container(
//                 height: getSize(context).height * 0.08,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                     color: AppColors.slidercolor.withOpacity(0.5),
//                     borderRadius: BorderRadius.only(
//                         bottomLeft: Radius.circular(17),
//                         bottomRight: Radius.circular(17))),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       pollsoptions("Yes", "25", AppColors.border_color,
//                           AppColors.app_text_color),
//                       pollsoptions("Matbe!", "28", AppColors.border_color,
//                           AppColors.app_text_color),
//                       pollsoptions("No!", '34', AppColors.app_primary_color,
//                           AppColors.app_primary_color)
//                     ],
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget pollsoptions(
//       String data, String number, Color stringcolor, Color numbercolors) {
//     return Row(
//       children: [
//         Text(data,
//             style: TextStyles.caption2(
//                 fontWeight: FontWeight.normal,
//                 color: stringcolor,
//                 fontSize: 16)),
//         addHorizontal(10),
//         Text(number,
//             style: TextStyles.caption2(
//                 fontWeight: FontWeight.bold, color: numbercolors, fontSize: 16))
//       ],
//     );
//   }
// }
// // addVertical(20),
// //               BottomUsersJudge(),