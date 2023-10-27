import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/view/dash_board/add_feed/all_notification/feed_creating_screen.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../core/api_mixin.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../widget/alert_dialogue_box_component.dart';

class PostCreatedSuccessScreen extends StatelessWidget with BaseContextHelpers{
  const PostCreatedSuccessScreen({super.key});
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 2), () async {
      Navigator.pushNamed(context, RouteList.feedCreatingScreen);
    });
   return SafeArea(
     child: Scaffold(
      backgroundColor: AppColors.white,
      body: DialogueBoxComponent(title:'Post Created Successfully',
       subtitle: 'Post / Poll, we will verify and \nactivate and publish. If your post \nhave any unwanted information it\n will not publish and inactive.',
      images: ImageConstants.kycSuccessful,
      )
     ),
   );
  }
}