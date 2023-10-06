import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

import '../widget/button.dart';

class SelectlanguagesScreen extends StatelessWidget with BaseContextHelpers {
  final List<String> languages = ['English', 'తెలుగు'];
  int selectedLanguageIndex = 0;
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
              addVertical(20),
              Text(
                StringConstants.selectLanguage.t(context),
                style: TextStyles.subtitle(),
              ),
              addVertical(16),
              Text(
                StringConstants.pleaseSelectyour.t(context),
                style: TextStyles.body2(),
              ),
              addVertical(20),
              Center(
                child: SvgPicture.asset(
                  "assets/svg/Component 296.svg",
                  
                ),
              ),
              addVertical(30),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ToggleSwitch(
                  //   minWidth: 90.0,
                  //   minHeight: 40.0,
                  //   fontSize: 16.0,
                  //   initialLabelIndex: selectedLanguageIndex,
                  //   cornerRadius: 20.0,
                  //   activeFgColor: Colors.white,
                  //   inactiveBgColor: Colors.grey,
                  //   activeBgColors: [Colors.grey,Colors.white],
                  //   labels: languages,
                  //   onToggle: (index) {
                  //     selectedLanguageIndex = index!;
                  //   },
                  // ),
                  addVertical(30),
                  Button(
                    text: StringConstants.getStarted.t(context),
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
