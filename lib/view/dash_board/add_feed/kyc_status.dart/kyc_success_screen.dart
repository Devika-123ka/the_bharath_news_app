import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/route_constant.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:the_bharat_news_app/view/dash_board/add_feed/feed_dilogue_boxes/kyc_pending_dialoguebox.dart';

import '../../../../common/constants/image_constants.dart';
import '../../../widget/alert_dialogue_box_component.dart';

class KycSuccessScreen extends StatelessWidget with BaseContextHelpers{
  const KycSuccessScreen({super.key});
  @override
  Widget build(BuildContext context) {
   return SafeArea(
     child: Scaffold(
      backgroundColor: AppColors.white,
      body: InkWell(
        onTap: (){
          Navigator.pushNamed(context, RouteList.feedCreatingScreen);
        },
        child: DialogueBoxComponent(title:'KYC Verified Successfully',
         subtitle: "Your Aadhaar card verify, Now your\n journalist profile is active now you\n can start posting the NEWS and Poll.",
        images: ImageConstants.kycSuccessful,
        richtext1:'Need help? Email:',
        richText2: 'help@thebharatnews.in', ),
      )
     ),
   );
  }
}