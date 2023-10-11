import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/route_constant.dart';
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
          child: ValueListenableBuilder(
              valueListenable: selecteButtonNotifier,
              builder: (context, value, child) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    addVertical(40),
                    Text(
                      value == 0
                          ? StringConstants.selectLanguage.t(context)
                          : "భాషను ఎంచుకోండి",
                      style: TextStyles.subtitle(),
                    ),
                    addVertical(20),
                    Text(
                      value == 0
                          ? StringConstants.pleaseSelectyour.t(context)
                          : "దయచేసి మీ ప్రాధాన్య భాషను ఎంచుకోండి",
                      style: TextStyles.body2(),
                    ),
                    addVertical(getSize(context).height * 0.12),
                    Center(
                      child: value == 0
                          ? SvgPicture.asset(ImageConstants.englishlang)
                          : SvgPicture.asset(ImageConstants.telugulang),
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
                          primary: value == 0
                              ? AppColors.app_secondary_color
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(10),
                          onPressed: () {
                            selecteButtonNotifier.value = 0;
                          },
                        ),
                        addHorizontal(5),
                        Button(
                          width: getSize(context).width * 0.4,
                          buttonHeight: getSize(context).height * 0.05,
                          fontSize: 16,
                          text: "తెలుగు",
                          btnTxtColor: AppColors.app_primary_color,
                          primary: value == 1
                              ? AppColors.app_secondary_color
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(10),
                          onPressed: () {
                            selecteButtonNotifier.value = 1;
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
                );
              }),
        ),
      ),
    );
  }
}
