import 'package:flutter/material.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../data/local_storage.dart';
import 'alert_dialogue_box_component.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/route_constant.dart';
import '../../common/constants/string_constants.dart';

class AccountDeletePopScreen extends StatelessWidget with BaseContextHelpers {
  const AccountDeletePopScreen({super.key});
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 2), () async {
      await LocalStorageClass.setAuthenticate(false);
      Navigator.pushNamedAndRemoveUntil(
          context, RouteList.loginScreen, (route) => false);
    });
    return SafeArea(
      child: Scaffold(
          backgroundColor: AppColors.white,
          body: DialogueBoxComponent(
            title: StringConstants.accountDeletedSuccessfully.t(context),
            subtitle: StringConstants.youCanRegisterAgain.t(context),
            images: ImageConstants.sucessimg,
            richtext1: '',
            richText2: '',
            richText3: '',
          )),
    );
  }
}
