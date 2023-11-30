import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../../../../core/api_mixin.dart';
import '../../../widget/alert_dialogue_box_component.dart';
import '../../../../common/constants/image_constants.dart';

class KycPendingScreen extends StatelessWidget with BaseContextHelpers{
  const KycPendingScreen({super.key});
  @override
  Widget build(BuildContext context) {
   return SafeArea(
     child: Scaffold(
      body: DialogueBoxComponent(title:StringConstants.yourKYCPending.t(context),
       subtitle: StringConstants.weWillVerifyYourAadhaarCardAndWeWillUpdateYouSoonToActiveYourJournalistProfile.t(context),
      images: ImageConstants.kycpendinglogo,
      richtext1:StringConstants.needHelpContactUs.t(context),
      richText2: StringConstants.needHelpemail.t(context),
      richText3:StringConstants.loginScreenMail.t(context),)
     ),
   );
  }
}