import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../widget/button.dart';

class LoginButtonScreen extends StatelessWidget with BaseContextHelpers{
  const LoginButtonScreen({super.key});
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    backgroundColor: AppColors.app_bgcolor,
    body: Column(
      children: [
        Container(
          height: getSize(context).height*0.5,
        ),
        Container(
          width: (getSize(context).width*0.8+30),
          height:(getSize(context).height*0.3+50),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              addVertical(24),
              Text(StringConstants.letsjoinwithusExploreNews.t(context),
              style: TextStyles.subtitle(fontSize: 30),textAlign: TextAlign.center,),
              addVertical(14),
              Text(StringConstants.loginButtonScreenSubTitle.t(context),
              style: TextStyles.body2(fontSize: 18,fontWeight: FontWeight.w400,),textAlign: TextAlign.center,),
              addVertical(37),
            Button(
              onPressed: (){},
              width: getSize(context).width*0.7,
              buttonHeight: getSize(context).height*0.06,
              text: StringConstants.loginButtonName.t(context),style: TextStyles.body3(fontSize: 18,color: AppColors.white),)  
            ],
          ),
        )
      ],
    ),
   );
  }
}