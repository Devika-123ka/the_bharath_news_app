import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import '../data/local_storage.dart';
import '../common/constants/route_constant.dart';
import '../models/Entity/sent_otp_entity.dart';
import '../models/Entity/verify_otp_entity.dart';
import '../utils/sucess_alert_dialog.dart';
import '../view/widget/loader.dart';
import '../repository/auth_repository.dart';

class AuthViewModel with ChangeNotifier {
  final _authRepository = AuthRepository();
  TextEditingController phonenoController = TextEditingController();

  String? otpValue;
  Future<void> otpSent(BuildContext context) async {
    showLoader("Login........", context);
    final result = await _authRepository
        .sentOtp(SentOtpEntity(phoneNumber: phonenoController.text));
    hideLoader(context);
    if (result.status == 200) {
      showDialog(context: context, builder: (_){
        return AlertDialog(
          title: Text(result.message??""),
          content: InkWell(
            onTap: () {
               Navigator.pushNamed(context, RouteList.otpScreen);
            },
            child: Text("Ok")),
        );
      });
     
     
    } else {
      showSnackBarMessage(context, result.message ?? "");
    }
    notifyListeners();
  }

  Future<void> verifyOtpSent(BuildContext context) async {
    showLoader("Otp Sent.............", context);
    final result = await _authRepository.verifyOtp(
        VerifyOtpEntity(phoneNumber: phonenoController.text, otp: otpValue));
    hideLoader(context);
    if (result.status == 200) {
      phonenoController.clear();
      showSnackBarMessage(context, result.message ?? "");
      Navigator.pushNamedAndRemoveUntil(
          context, RouteList.homeScreen, (route) => false);
      await LocalStorage.setPhoneNo(result.response?.phoneNumber ?? '');
      await LocalStorage.setUserId(result.response?.id ?? '');
      FirebaseMessaging.instance.subscribeToTopic(result.response?.id ?? '');
      await LocalStorage.setUserName('${result.response?.displayName ?? ''}');
      await LocalStorage.setAuthenticate(true);
      await LocalStorage.setEmail(result.response?.email ?? '');
      await LocalStorage.setKycStatus(result.response?.kycStatus ?? '');
      await LocalStorage.setGender(result.response?.gender ?? '');
      await LocalStorage.setDataBirth(result.response?.dateOfBirth ?? '');
      await LocalStorage.setId(result.response?.id??"");
    } else {
      showSnackBarMessage(context, result.message ?? "");
    }
    notifyListeners();
  }
}
