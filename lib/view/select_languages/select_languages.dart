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
              Center(
                child: SvgPicture.asset(
                  ImageConstants.languageSvg,
                  height: getSize(context).height * 0.15,
                  width: getSize(context).width * 0.05,
                ),
              ),
              addVertical(getSize(context).height * 0.12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Button(
                    width: getSize(context).width * 0.4,
                    buttonHeight: getSize(context).height * 0.05,
                    text: "English",
                    btnTxtColor: AppColors.app_primary_color,
                    primary: AppColors.white,
                    borderRadius: BorderRadius.circular(10),
                    onPressed: () {},
                  ),
                  addHorizontal(5),
                  Button(
                    width: getSize(context).width * 0.4,
                    buttonHeight: getSize(context).height * 0.05,
                    text: "తెలుగు",
                    btnTxtColor: AppColors.app_primary_color,
                    primary: AppColors.white,
                    borderRadius: BorderRadius.circular(10),
                    onPressed: () {},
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
