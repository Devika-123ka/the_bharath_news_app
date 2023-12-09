import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import '../../view_model/create_feed_viewmodel.dart';
import 'sms_screen.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/route_constant.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../view_model/auth_view_model.dart';
import '../widget/button.dart';
import 'resend_otp_timer.dart';
import 'package:sms_autofill/sms_autofill.dart';

// ignore: must_be_immutable
class OTPScreen extends StatelessWidget with BaseContextHelpers {
  OTPScreen({
    super.key,
  });
  // final FocusNode _otpFocusNode = FocusNode();
  TextEditingController otoController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    //FocusScope.of(context).requestFocus(_otpFocusNode);
    final viewModel = Provider.of<AuthViewModel>(context);
    final addingPreferenceViewModel = Provider.of<CreateFeedViewModel>(context);
    _listenForSms() async {
      await SmsAutoFill().listenForCode;
      SmsAutoFill().code.listen((code) {
        onOtpReceived(code);
      });
    }

    @override
    void initState() {
      _listenForSms();
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                addVertical(20),
                CircleAvatar(
                  backgroundColor: AppColors.white,
                  radius: 20,
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.arrow_back,
                      color: AppColors.app_text_color,
                    ),
                  ),
                ),
                addVertical(25),
                Padding(
                  padding: const EdgeInsets.only(left: 20, bottom: 12),
                  child: Text(
                    StringConstants.verifyotp.t(context),
                    style: TextStyles.subtitle(),
                  ),
                ),
                Card(
                  elevation: 0,
                  color: AppColors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusDirectional.circular(12)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        addVertical(20),
                        Text(
                          '${StringConstants.enterotptitle.t(context)} ${viewModel.phonenoController.text}',
                          style: TextStyles.body2(fontWeight: FontWeight.w500),
                        ),
                        addVertical(20),
                        SmsListenerWidget(
                          child: PinCodeTextField(
                            controller: otoController,
                            // focusNode: _otpFocusNode,
                            cursorColor: AppColors.border_color,
                            pastedTextStyle: TextStyles.body4(
                                color: AppColors.border_color, fontSize: 32),
                            textStyle: TextStyles.body4(
                                color: AppColors.border_color, fontSize: 30),
                            enablePinAutofill: true,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            appContext: context,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            keyboardType: TextInputType.number,
                            pinTheme: PinTheme(
                              activeBorderWidth: 0.5,
                              inactiveBorderWidth: 0.5,
                              selectedFillColor: AppColors.app_primary_color,
                              inactiveFillColor: AppColors.blue,
                              activeColor: AppColors.border_color,
                              disabledColor: AppColors.border_color,
                              selectedColor: AppColors.border_color,
                              inactiveColor: AppColors.border_color,
                              shape: PinCodeFieldShape.circle,
                              borderRadius: BorderRadius.circular(33),
                              fieldHeight: 65,
                              fieldWidth: 65,
                            ),
                            length: 4,
                            onCompleted: (v) {
                              // viewModel.setOtp(v);
                              viewModel.otpValue = v;
                            },
                            onChanged: (value) {
                              //viewModel.setOtp(value);
                            },
                          ),
                        ),
                        addVertical(10),
                        ResendOtpTimer(
                          onPressed: () {
                            viewModel.otpSent(context);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                addVertical(20),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: InkWell(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                      Navigator.pushNamed(context, RouteList.loginScreen);
                    },
                    child: Text(
                      StringConstants.editPhoneNumber.t(context),
                      style: TextStyles.body4(
                        color: AppColors.border_color,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                addVertical(30),
                Center(
                  child: Button(
                    width: getSize(context).width * 0.68,
                    text: StringConstants.verifyNow.t(context),
                    onPressed: () async {
                      await viewModel.verifyOtpSent(context);
                      await addingPreferenceViewModel.getAllPreferencesdata();
                      await addingPreferenceViewModel.getPreferenceData == null
                          ? Navigator.pushNamedAndRemoveUntil(context,
                              RouteList.selectNewsPreference, (route) => false)
                          : Navigator.pushNamedAndRemoveUntil(
                              context, RouteList.homeScreen, (route) => false);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String generateRandomOtp() {
    Random random = Random();
    return (1000 + random.nextInt(9000)).toString();
  }

  void onOtpReceived(String otp) {
    otoController.text = otp;
  }
}
