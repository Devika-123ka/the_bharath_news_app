import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../core/api_mixin.dart';
import '../widgets/carouseal_slider_component.dart';

class OnBoardingScreen extends StatelessWidget with BaseContextHelpers{
  const OnBoardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      body:   Column(
      children: [
              Container(
                width: getSize(context).width*0.2,
                height: (getSize(context).height*0.4+58)
              ),
            CarousealSliders()
          ],
        ),
    );

   
  }
}