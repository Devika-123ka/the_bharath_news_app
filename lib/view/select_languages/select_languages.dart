import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:the_bharat_news_app/common/constants/route_constant.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../widget/button.dart';

class SelectlanguagesScreen extends StatelessWidget with BaseContextHelpers {
  SelectlanguagesScreen({super.key});

 final ValueNotifier<int> selecteButtonNotifier = ValueNotifier<int>(0);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              addVertical(40),
              Text(
                StringConstants.selectLanguage.t(context),
                style: TextStyles.subtitle(),
              ),
              addVertical(20),
              Text(
                StringConstants.pleaseSelectyour.t(context),
                style: TextStyles.body2(),
              ),
              addVertical(getSize(context).height * 0.12),
              ValueListenableBuilder(
                valueListenable:selecteButtonNotifier,
                builder: (BuildContext context, dynamic value, Widget? child) {
                  return   Center(
                    child:value == 0 ?
                     SvgPicture.asset(ImageConstants.englishlang):SvgPicture.asset(ImageConstants.telugulang),
                    
                  );
                },
              ),
              addVertical(getSize(context).height * 0.12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ValueListenableBuilder(
                    valueListenable: selecteButtonNotifier,
                    builder: (context, value, child) {
                      return Button(
                        width: getSize(context).width * 0.4,
                        buttonHeight: getSize(context).height * 0.05,
                        text: "English",
                        btnTxtColor: AppColors.app_primary_color,
                        primary: value==0?AppColors.app_secondary_color:AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                        onPressed: () {
                          
                          selecteButtonNotifier.value=0;
                        
                        },
                      );
                    }, 
                  ),
                  addHorizontal(5),
                  ValueListenableBuilder(
                    valueListenable: selecteButtonNotifier,
                    builder: (BuildContext context, value, Widget? child) {
                      return Button(
                        width: getSize(context).width * 0.4,
                        buttonHeight: getSize(context).height * 0.05,
                        text: "తెలుగు",
                        btnTxtColor: AppColors.app_primary_color,
                        primary:  value==1?AppColors.app_secondary_color:AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                        onPressed: () {
                         
                          selecteButtonNotifier.value=1;
                        },
                      );
                    },
                  ),
                ],
              ),
              addVertical(30),
              Center(
                child: Button(
                  width: getSize(context).width * 0.6,
                  buttonHeight: getSize(context).height * 0.06,
                  text: StringConstants.getStarted.t(context),
                  onPressed: () {
                    context.go(RouteList.onboardingScreen);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
