import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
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
      Navigator.pushNamed(context, RouteList.homeScreen);
    });
   return SafeArea(
     child: Scaffold(
      backgroundColor: AppColors.white,
      body: DialogueBoxComponent(title:StringConstants.postCreatedSuccessfully.t(context),
       subtitle: StringConstants.PostPollwewillverifyandactivateandpublishIfyourposthaveanyunwantedinformationitwillnotpublishandinactive.t(context),
      images: ImageConstants.kycSuccessful,
      )
     ),
   );
  }
}