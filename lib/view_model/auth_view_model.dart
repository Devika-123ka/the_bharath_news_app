import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../utils/alert_dialog.dart';
import '../utils/loaders.dart';

import '../data/local_storage.dart';
import '../common/constants/route_constant.dart';
import '../models/Entity/sent_otp_entity.dart';
import '../models/Entity/verify_otp_entity.dart';

import '../repository/auth_repository.dart';
import 'dash_board_viewmodel.dart';
import 'likes_view_model.dart';
import 'profile_view_model.dart';

class AuthViewModel with ChangeNotifier {
  final _authRepository = AuthRepository();
  TextEditingController phonenoController = TextEditingController();

  String? otpValue;
  Future<void> otpSent(BuildContext context) async {
   // LoadersWigdet.Gfload();
    Loaders.circularShowLoader(context);
    //showLoader("Login........", context);
    final result = await _authRepository
        .sentOtp(SentOtpEntity(phoneNumber: phonenoController.text));
          Loaders.circularHideLoader(context);
    if (result.status == 200) {
      toastmessage(result.message ?? "");
      Navigator.pushNamed(context, RouteList.otpScreen);
    } else {
       alertPopup(context, result.message ?? "");
    }
    notifyListeners();
  }

  Future<void> verifyOtpSent(BuildContext context) async {
     Loaders.circularShowLoader(context);
    // showLoader("Otp Sent.............", context);
    final result = await _authRepository.verifyOtp(
        VerifyOtpEntity(phoneNumber: phonenoController.text, otp: otpValue));
    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      phonenoController.clear();
     toastmessage(result.message ?? "");
      //showSnackBarMessage(context, result.message ?? "");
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
      await LocalStorage.setId(result.response?.id ?? "");
      await LocalStorage.setRoleType(result.response?.roleType ?? '');
      Provider.of<DashBoardViewModel>(context, listen: false).getAllFeeds();
      Provider.of<LikesViewModel>(context, listen: false).getMyLikesList();
      Provider.of<ProfileViewModel>(context, listen: false).getProfileDetails();
    } else {
      alertPopup(context, result.message ?? "");
      //showSnackBarMessage(context, result.message ?? "");
    }
    notifyListeners();
  }
}
