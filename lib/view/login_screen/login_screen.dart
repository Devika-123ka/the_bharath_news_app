import 'package:flutter/material.dart';
import '../../common/extenstions/string_extenstions.dart';
import 'package:the_bharat_news_app/view/widget/button.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';
import '../../common/constants/string_constants.dart';

class LoginScreen extends StatelessWidget with BaseContextHelpers{
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: AppColors.app_bgcolor,
    body: Padding(
      padding: const EdgeInsets.only(left: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children :[
            addVertical(120),
            Text(StringConstants.welcomeBack.t(context),style: TextStyles.subtitle(),),
            addVertical(16),
            Text(StringConstants.loginnScreentext1.t(context),
            style: TextStyles.body2(fontWeight: FontWeight.w400,),),
          ]),
        ),
          addVertical(26),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
            height: getSize(context).height*0.06,
            width: getSize(context).width*0.8,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(30)
            ),
              child: TextFormField(
                    style: TextStyles.body2(),
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: StringConstants.enterPhoneNumber.t(context),
                      hintStyle: TextStyles.body2(color: AppColors.sub_title_color),
                      suffixIcon:const Icon(Icons.clear,color: AppColors.app_text_color,),
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          addHorizontal(15),
                          addVertical(6),
                          Text(
                            "+91",
                            style: TextStyles.body2(),
                          ),
                         const VerticalDivider(thickness:2,color:AppColors.app_bgcolor,endIndent: 6,indent: 6,)
                        ],
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                       focusedBorder: OutlineInputBorder(
                                      borderSide:const BorderSide(color:AppColors.border_color),
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                    ),
                    
                  ),
            ),
          ),
          addVertical(42),
        Column( 
          crossAxisAlignment: CrossAxisAlignment.start,
          children :[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(StringConstants.loginnScreentext2.t(context),style:TextStyles.body2(fontWeight: FontWeight.w500,fontSize: 15) ,),
          ),
          addVertical(8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                InkWell(
                  onTap: (){},
                  child:  Text(StringConstants.privacyPolicy.t(context),style:const TextStyle(decoration: TextDecoration.underline,
                              decorationThickness:2,
                              decorationColor: AppColors.sub_title_color,
                              fontSize: 15,fontWeight: FontWeight.w400,color: AppColors.app_text_color)),
                ),
                 Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 10),
                   child: Text(StringConstants.and.t(context),style:TextStyles.body2(fontWeight: FontWeight.w500,fontSize: 15)),
                 ),
                  InkWell(
                    onTap: (){},
                    child:Text(StringConstants.termsfUse.t(context),
                    style:const TextStyle(decoration: TextDecoration.underline,
                    decorationThickness:2,
                    decorationColor: AppColors.sub_title_color,
                    fontSize: 15,fontWeight: FontWeight.w400,color: AppColors.app_text_color)),
                  ) ,       
              ],
            ),
          ),
          addVertical(30),
         Padding(
           padding: const EdgeInsets.only(left: 30),
           child: Align(
            alignment:Alignment.centerLeft ,
             child: Button(
              onPressed: (){},
               width:getSize(context).width*0.6,
               buttonHeight: getSize(context).height*0.06,
               text:StringConstants.getOTP.t(context) ,
               style: TextStyles.body1(fontSize: 18,color: AppColors.white),),
           ),
         ) ,
          addVertical(15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(StringConstants.needHelpContactUS.t(context),style:TextStyles.body4()),
              Text(StringConstants.loginScreenMail.t(context),style: TextStyles.body4(color: AppColors.app_primary_color),)
            ],
          ),
        )
        ]
         )
    
        ],
      ),
    ),
  );
    
  }
}