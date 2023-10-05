import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:the_bharat_news_app/view/widgets/carouseal_slider_component.dart';
import 'package:the_bharat_news_app/view/widgets/onboarding_image.dart';

class OnBoardingScreen extends StatelessWidget with BaseContextHelpers{
  const OnBoardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.white,
      body:   Column(
      children: [
              Container(
                width: getSize(context).width*0.2,
                height: getSize(context).height*0.5,
              ),
            CarousealSliders()
          ],
        ),
    );

   
  }
}