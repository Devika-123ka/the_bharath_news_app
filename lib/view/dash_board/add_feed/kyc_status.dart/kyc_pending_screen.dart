import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:the_bharat_news_app/view/widget/alert_dialogue_box_component.dart';

import '../../../../common/constants/image_constants.dart';

class KycPendingScreen extends StatelessWidget with BaseContextHelpers{
  const KycPendingScreen({super.key});
  @override
  Widget build(BuildContext context) {
   return SafeArea(
     child: Scaffold(
      body: DialogueBoxComponent(title:'Your KYC pending',
       subtitle: "We will verify your Aadhaar card and \nwe will update you soon to active\n your journalist profile.",
      images: ImageConstants.kycpendinglogo,
      richtext1:'Need help? Email:',
      richText2: 'help@thebharatnews.in', )
     ),
   );
  }
}