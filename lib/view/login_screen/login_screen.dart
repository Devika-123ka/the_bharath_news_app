import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:the_bharat_news_app/view/widgets/login_textformfield_component.dart';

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
              Text('Welcome back',style: TextStyles.subtitle(),),
              addVertical(16),
              Text("Simply enter your phone number\n to login or create an account.",
              style: TextStyles.body2(fontWeight: FontWeight.w500),),
            ]),
          ),
        ),
          addVertical(26),
          LoginTextfield(hintText: "Enter your Phone Number",
          ),
          addVertical(42),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column( 
            crossAxisAlignment: CrossAxisAlignment.start,
            children :[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text("By using our mobile app, you agree to our",style:TextStyles.body2(fontWeight: FontWeight.w500) ,),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextButton(onPressed: (){},
                 child:const Text("Privacy Policy",style:TextStyle(decoration: TextDecoration.underline,
              decorationThickness:2,
              decorationColor: AppColors.app_text_color,
              fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.app_text_color))
                 ),
                 Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 10),
                   child: Text("and",style:TextStyles.body2(fontWeight: FontWeight.w500)),
                 ),
                  TextButton(onPressed: (){},
              child:const Text("Terms of Use",
              style:TextStyle(decoration: TextDecoration.underline,
              decorationThickness:2,
              decorationColor: AppColors.app_text_color,
              fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.app_text_color))
                               ) ,       
              ],
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("Need help? Contact us at ",style:TextStyles.body4() ,),
                Text("help@thebharatnews.in",style: TextStyles.body4(color: AppColors.app_primary_color),)
              ],
            ),
          )
          ]
           ),
        )
    
        ],
      ),
    ),
  );
    
  }
}