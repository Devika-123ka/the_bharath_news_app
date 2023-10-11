import 'package:flutter/material.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../account_create_successful/account_sucessful.dart';

class SuccessFull extends StatelessWidget {
  SuccessFull({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: successAleartBox(
      //   images:ImageConstants.sucessfullimage,
      //     title_Success: StringConstants.title_Success.t(context),
      //     subtitle_success: StringConstants.subtitle_success.t(context),
      //     bottom_help: StringConstants.bottom_help.t(context),
      //     need_helps: StringConstants.need_helps.t(context)),
    );
  }
}
