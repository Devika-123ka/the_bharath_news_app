import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../widget/alert_dialogue_box_component.dart';

class KycBlockedScreen extends StatelessWidget with BaseContextHelpers{
  const KycBlockedScreen({super.key});
  @override
  Widget build(BuildContext context) {
   return SafeArea(
     child: Scaffold(
      backgroundColor: AppColors.white,
      body: DialogueBoxComponent(title:'Your Account is Blocked',
       subtitle:  "Your account got blocked due to\n unwanted news posted in the\n application.",
      images: ImageConstants.accountblockedlogo,
      richtext1:'Need help? Email:',
      richText2: 'help@thebharatnews.in', )
     ),
   );
  }
}