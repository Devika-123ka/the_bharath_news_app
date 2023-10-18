// import 'package:flutter/material.dart';
// //import 'followed_screen.dart';
// //import 'liked_screen.dart';

// import '../../../common/constants/app_colors.dart';
// import '../../../common/constants/string_constants.dart';
// import '../../../common/constants/text_styles.dart';
// import '../../../core/api_mixin.dart';
// import 'allnotification_screen.dart';
// import 'pollScreen.dart';

// class NotificationScreen extends StatelessWidget with BaseContextHelpers {
//   const NotificationScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: DefaultTabController(
//         length: 1,
//         child: Scaffold(
//           appBar: AppBar(
//             bottom:  TabBar(
//               labelPadding: EdgeInsets.all(8),
//               indicatorColor: AppColors.app_bgcolor,
//               labelColor: AppColors.black,
//               dividerColor: AppColors.app_bgcolor,
//               indicatorSize: TabBarIndicatorSize.tab,
//               unselectedLabelColor: AppColors.app_text_color,
//               tabs: [
//                 Tab(text: ("")),
//                 // Tab(
//                 //   text: (StringConstants.Followed),
//                 // ),
//                 // Tab(
//                 //   text: (StringConstants.Liked),
//                 // ),
//                 // Tab(
//                 //   text: (StringConstants.Polls),
//                 // ),
//               ],
//             ),
//             title: Text(
//               StringConstants.AllNotifications,
//               style: TextStyles.subtitle(),
//             ),
//             backgroundColor: AppColors.app_bgcolor,
//           ),
//           body: TabBarView(
//             children: [
//               AllNotificationScreen(),
//               // FollowedScreen(),
//               // LikedFeedScreen(),
//               // PollScreens(),
//             ],
//           ),
//           backgroundColor: AppColors.app_bgcolor,
//         ), // Scaffold
//       ), // DefaultTabController
//     ); // MaterialApp
//   }
// }

import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:the_bharat_news_app/view/dash_board/notifications/allnotification_screen.dart';

class NotificationScreen extends StatelessWidget with BaseContextHelpers{
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.slidercolor.withOpacity(0.3),
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0.5,
        title: Padding(
        padding: const EdgeInsets.only(top: 23,bottom: 21,left: 20),
        child: Text( StringConstants.AllNotifications,),
      ),),
      body:
      Column(
        children: [
          addVertical(25),
          Expanded(child: AllNotificationScreen()),
        ],
      ) ,
    );
  }
}
