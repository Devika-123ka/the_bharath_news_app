import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
        body: Column(children: [
          addVertical(getSize(context).height * 0.4 + 40),
          Card(
              color: AppColors.white,
              elevation: 0,
              surfaceTintColor: AppColors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              margin: EdgeInsets.only(left: 40, right: 24),
              child: Padding(
                padding: const EdgeInsets.all(15),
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
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    addVertical(37),
                    Button(
                      onPressed: () {
                        context.go(RouteList.loginScreen);
                      },
                      width: getSize(context).width * 0.6,
                      buttonHeight: getSize(context).height * 0.06,
                      text: StringConstants.loginButtonName.t(context),
                      style: TextStyles.body3(
                          fontSize: 18, color: AppColors.white),
                    ),
                  ],
                ),
              ))
        ]));
  }
}
