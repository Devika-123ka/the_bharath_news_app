import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/data/local_storage.dart';
import '../../utils/app_localization.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/route_constant.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../view_model/dash_board_viewmodel.dart';
import '../../view_model/profile_view_model.dart';
import '../widget/button.dart';
  final ValueNotifier<int> selectLanguageNotifier = ValueNotifier<int>(0);

class SelectlanguagesScreen extends StatelessWidget with BaseContextHelpers {
  SelectlanguagesScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final profileViewModel = Provider.of<ProfileViewModel>(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: ValueListenableBuilder(
            valueListenable: selectLanguageNotifier,
            builder: (context, value, child) {
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    addVertical(getSize(context).height * 0.1),
                    SizedBox(
                      height: 30,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Text(
                          value == 0
                              ? StringConstants.selectLanguage.t(context)
                              : "భాషను ఎంచుకోండి",
                          style:
                              TextStyles.subtitle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    addVertical(16),
                    SizedBox(
                      height: 30,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Text(
                          value == 0
                              ? StringConstants.pleaseSelectyour.t(context)
                              : "దయచేసి మీ ప్రాధాన్య భాషను ఎంచుకోండి",
                          style:
                              TextStyles.body2(color: AppColors.app_text_color),
                        ),
                      ),
                    ),
                    addVertical(getSize(context).height * 0.12),
                    SizedBox(
                      height: getSize(context).height * 0.16,
                      child: Center(
                        child: value == 0
                            ? Visibility(
                                visible: value == 0,
                                maintainState: true,
                                maintainAnimation: true,
                                child: SvgPicture.asset(
                                  ImageConstants.englishlang,
                                  fit: BoxFit.fitHeight,
                                ))
                            : Visibility(
                                visible: value == 1,
                                maintainState: true,
                                maintainAnimation: true,
                                child: SvgPicture.asset(
                                  ImageConstants.telugulang,
                                  fit: BoxFit.fitHeight,
                                )),
                      ),
                    ),
                    addVertical(getSize(context).height * 0.12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Button(
                          fontWeight: FontWeight.bold,
                          width: getSize(context).width * 0.4,
                          buttonHeight: getSize(context).height * 0.05,
                          text: "English",
                          btnTxtColor: AppColors.app_primary_color,
                          primary: value == 0
                              ? AppColors.app_secondary_color
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(10),
                          onPressed: () async {
                            await LocalStorageClass.setLanguage("en");
                            AppLocalizations.delegate.load(Locale('en'));
                            selectLanguageNotifier.value = 0;
                          },
                        ),
                        addHorizontal(5),
                        Button(
                          width: getSize(context).width * 0.4,
                          buttonHeight: getSize(context).height * 0.05,
                          text: "తెలుగు",
                          btnTxtColor: AppColors.app_primary_color,
                          primary: value == 1
                              ? AppColors.app_secondary_color
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(10),
                          onPressed: () async {
                            await LocalStorageClass.setLanguage("te");
                            AppLocalizations.delegate.load(Locale('te'));
                            selectLanguageNotifier.value = 1;
                          },
                        ),
                      ],
                    ),
                    addVertical(30),
                    Center(
                      child: profileViewModel.isFormProfile
                          ? Button(
                              width: getSize(context).width * 0.6,
                              buttonHeight: getSize(context).height * 0.06,
                              text: StringConstants.apply.t(context),
                              onPressed: () {
                                Navigator.pushNamedAndRemoveUntil(context,
                                    RouteList.homeScreen, (route) => false);
                                Provider.of<DashBoardViewModel>(context,
                                        listen: false)
                                    .screenIndex = 2;
                                profileViewModel.isFormProfile = false;
                              },
                            )
                          : Button(
                              width: getSize(context).width * 0.6,
                              buttonHeight: getSize(context).height * 0.06,
                              text: StringConstants.getStarted.t(context),
                              onPressed: () {
                                Navigator.pushNamed(
                                    context, RouteList.loginScreen);
                                FirebaseMessaging.instance
                                    .subscribeToTopic("TheBharat");
                              },
                            ),
                    ),
                  ],
                ),
              );
            }),
      ),
    );
  }
}
