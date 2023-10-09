import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../widget/button.dart';

class SelectlanguagesScreen extends StatelessWidget with BaseContextHelpers {
  SelectlanguagesScreen({super.key});
 final ValueNotifier<String> selectedImageNotifier = ValueNotifier<String>(ImageConstants.englishlang);
 final ValueNotifier<Color> selectedButtonColorNotifier = ValueNotifier<Color>(AppColors.white);
    final ValueNotifier<Color> selectedButtonColor = ValueNotifier<Color>(AppColors.white);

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
                child:
                 ValueListenableBuilder<String>(
              valueListenable: selectedImageNotifier,
              builder: (context, selectedImage, child) {
                return SvgPicture.asset(selectedImage);
              },
            ),
                //  SvgPicture.asset(
                //   ImageConstants.languageSvg,
                //   height: getSize(context).height * 0.15,
                //   width: getSize(context).width * 0.05,
                // ),
              ),
              addVertical(getSize(context).height * 0.12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ValueListenableBuilder(
                    valueListenable: selectedButtonColorNotifier,
                    builder: (context, selecteColor, child) {
                      return Button(
                        width: getSize(context).width * 0.4,
                        buttonHeight: getSize(context).height * 0.05,
                        text: "English",
                        btnTxtColor: AppColors.app_primary_color,
                        primary: selecteColor,
                        borderRadius: BorderRadius.circular(10),
                        onPressed: () {
                          selectedImageNotifier.value=ImageConstants.englishlang;
                           selectedButtonColorNotifier.value=AppColors.app_secondary_color;
                        
                        },
                      );
                    }, 
                  ),
                  addHorizontal(5),
                  ValueListenableBuilder(
                    valueListenable: selectedButtonColor,
                    builder: (BuildContext context, selectColor, Widget? child) {
                      return Button(
                        width: getSize(context).width * 0.4,
                        buttonHeight: getSize(context).height * 0.05,
                        text: "తెలుగు",
                        btnTxtColor: AppColors.app_primary_color,
                        primary: selectColor,
                        borderRadius: BorderRadius.circular(10),
                        onPressed: () {
                          selectedImageNotifier.value=ImageConstants.telugulang;
                          selectedButtonColor.value=AppColors.app_secondary_color;
                        },
                      );;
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
                    context.goNamed("/onboardingScreen");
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
