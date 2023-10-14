import 'package:flutter/material.dart';


import '../../common/constants/app_colors.dart';
import '../../common/constants/route_constant.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../widget/button.dart';

class PreLoginScreen extends StatelessWidget with BaseContextHelpers {
  const PreLoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        body: Column(
         
          children: [
          Container(
               // width: getSize(context).width*0.2,
                height: (getSize(context).height*0.4)
              ),
          Container(
              
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.white),
             
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 40),
                child: Column(
                  children: [
                    addVertical(24),
                    Text(
                      StringConstants.letsjoinwithusExploreNews.t(context),
                      style: TextStyles.subtitle(fontSize: 30),
                      textAlign: TextAlign.center,
                    ),
                    addVertical(14),
                    Text(
                      StringConstants.loginButtonScreenSubTitle.t(context),
                      style: TextStyles.body2(
                       
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    addVertical(28),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Button(
                        onPressed: () {
                          
                          Navigator.pushNamed(context, RouteList.loginScreen);
                        },
                        width: getSize(context).width * 0.6,
                       
                        text: StringConstants.loginButtonName.t(context),
                        style: TextStyles.body3(
                            fontSize: 18, color: AppColors.white),
                      ),
                    ),
                  ],
                ),
              ))
        ]));
  }
}
