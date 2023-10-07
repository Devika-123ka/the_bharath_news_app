import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';
import '../widgets/login_textformfield_component.dart';
import '../../common/constants/string_constants.dart';

class LoginScreen extends StatelessWidget with BaseContextHelpers{
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: AppColors.app_bgcolor,
    body: Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children :[
              addVertical(120),
              Text(StringConstants.welcomeBack,style: TextStyles.subtitle(),),
              addVertical(16),
              Text(StringConstants.loginnScreentext1,
              style: TextStyles.body2(fontWeight: FontWeight.w400),),
            ]),
          ),
        ),
          addVertical(26),
          LoginTextfield(hintText:StringConstants.enteryourPhoneNumber,
          ),
          addVertical(42),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column( 
            crossAxisAlignment: CrossAxisAlignment.start,
            children :[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(StringConstants.loginnScreentext2,style:TextStyles.body2(fontWeight: FontWeight.w500,fontSize: 14) ,),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                InkWell(
                  onTap: (){},
                  child: const Text(StringConstants.privacyPolicy,style:TextStyle(decoration: TextDecoration.underline,
                              decorationThickness:2,
                              decorationColor: AppColors.app_text_color,
                              fontSize: 15,fontWeight: FontWeight.w400,color: AppColors.app_text_color)),
                ),
                 Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 10),
                   child: Text(StringConstants.and,style:TextStyles.body2(fontWeight: FontWeight.w500,fontSize: 14)),
                 ),
                  InkWell(
                    onTap: (){},
                    child: const Text(StringConstants.termsofUse,
                    style:TextStyle(decoration: TextDecoration.underline,
                    decorationThickness:2,
                    decorationColor: AppColors.app_text_color,
                    fontSize: 14,fontWeight: FontWeight.w400,color: AppColors.app_text_color)),
                  ) ,       
              ],
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(StringConstants.needhelpContactusat,style:TextStyles.body4() ,),
                Text(StringConstants.loginScreenMail,style: TextStyles.body4(color: AppColors.app_primary_color),)
              ],
            ),
          ),
          
          ]
           ),
        ),

   
        ],
      ),
    ),
  );
    
  }
}