import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/common/constants/image_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import 'package:the_bharat_news_app/view/widget/button.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../core/api_mixin.dart';
import '../../common/constants/text_styles.dart';
import '../../view_model/profile_view_model.dart';

// ignore: must_be_immutable
class AccountDeleteSuccessScreen extends StatelessWidget with BaseContextHelpers {
  AccountDeleteSuccessScreen(
      {super.key,});
  @override
  Widget build(BuildContext context) {
    final profileViewModel = Provider.of<ProfileViewModel>(context);
    final ValueNotifier<int> selecteButtonNotifier = ValueNotifier<int>(1);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor.withOpacity(0.95),
      body: Center(
        child: Align(
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Card(
                  elevation: 0.5,
                  color: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusDirectional.circular(20),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        addVertical(20),
                        SvgPicture.asset(
                          ImageConstants.accountDelete,
                          height: getSize(context).height * 0.09,
                          width: getSize(context).width * 0.09,
                        ),
                        addVertical(15),
                        Text(
                          StringConstants.deleteMyAccount.t(context),
                          style: TextStyles.body1(
                              fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        addVertical(10),
                        Text(
                         StringConstants.onceYouSelectdeleteyouraccountwillbedeletedcompletelyandyoucannotrecoveranyofyourinformationforexamplecreatedfeedPollsLikesKYC.t(context),
                          style: TextStyles.body2(
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                              color: AppColors.sub_title_color),
                          textAlign: TextAlign.center,
                        ),
                        addVertical(30),
                      ],
                    ),
                  ),
                ),
                addVertical(14),
                ValueListenableBuilder(
              valueListenable: selecteButtonNotifier,
              builder: (context, value, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Button(
                        width: (getSize(context).width * 0.4),
                        buttonHeight: (getSize(context).height * 0.06),
                        text: StringConstants.yess.t(context),
                        btnTxtColor: value == 0
                            ? AppColors.white
                            : AppColors.app_primary_color,
                        primary: value == 0
                            ? AppColors.app_primary_color
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(30),
                        onPressed: () {
                          selecteButtonNotifier.value = 0;
                           profileViewModel.accountDelete(context);
                        },
                      ),
                      addHorizontal(5),
                      Button(
                        width: (getSize(context).width * 0.4),
                        buttonHeight: (getSize(context).height * 0.06),
                        fontSize: 16,
                        text: StringConstants.Noo.t(context),
                        btnTxtColor: value == 1
                            ? AppColors.white
                            : AppColors.app_primary_color,
                        primary: value == 1
                            ? AppColors.app_primary_color
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(30),
                        onPressed: () {
                            selecteButtonNotifier.value = 1;
                            Navigator.pop(context);
                         
                        },
                      ),
                    ],
                  ),
                );
              }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
