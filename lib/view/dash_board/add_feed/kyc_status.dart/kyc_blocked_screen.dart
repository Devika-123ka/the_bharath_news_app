import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../core/api_mixin.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../widget/alert_dialogue_box_component.dart';

class KycBlockedScreen extends StatelessWidget with BaseContextHelpers{
  const KycBlockedScreen({super.key});
  @override
  Widget build(BuildContext context) {
   return SafeArea(
     child: Scaffold(
      backgroundColor: AppColors.white,
      body: DialogueBoxComponent(title:StringConstants.yourAccountisBlocked.t(context),
       subtitle:  StringConstants.YourAccountGotBlockedDueToUnwantedNewsPostedInTheApplication.t(context),
      images: ImageConstants.accountblockedlogo,
      richtext1:StringConstants.needHelpContactUs.t(context),
      richText2: StringConstants.needHelpemail.t(context),
      richText3:StringConstants.loginScreenMail.t(context), )
     ),
   );
  }
}