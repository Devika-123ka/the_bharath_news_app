import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/sucess_alert_dialog.dart';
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
  TextEditingController otoController = TextEditingController();
  final FocusNode focusNode = FocusNode();

  bool get isKeyboardHidden => phonenoController.text.length == 10;
  String? otpValue;
  String _otp = '';
  String get otp => _otp;

  void setOtp(String newOtp) {
    _otp = newOtp;
    notifyListeners();
  }

  void checkAndHideKeyboard() {
    if (isKeyboardHidden) {
      focusNode.unfocus();
    }
    notifyListeners();
  }

  Future<void> otpSent(BuildContext context) async {
    // LoadersWigdet.Gfload();
    Loaders.circularShowLoader(context);
    //showLoader("Login........", context);
    final result = await _authRepository
        .sentOtp(SentOtpEntity(phoneNumber: phonenoController.text));
    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      // toastmessage(result.message ?? "");

      showSnackBarMessage(context, result.message ?? "");
      Navigator.pushNamed(context, RouteList.otpScreen);
    } else {
      alertPopup(context, result.message ?? "");
    }
    notifyListeners();
  }

  Future<void> verifyOtpSent(BuildContext context) async {
    Loaders.circularShowLoader(context);
    final result = await _authRepository.verifyOtp(
        VerifyOtpEntity(phoneNumber: phonenoController.text, otp: otpValue));
    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      phonenoController.clear();
      showSnackBarMessage(context, result.message ?? "");
      await LocalStorageClass.setPhoneNo(result.response?.phoneNumber ?? '');
      await LocalStorageClass.setUserId(result.response?.id ?? '');
      FirebaseMessaging.instance.subscribeToTopic(result.response?.id ?? '');
      await LocalStorageClass.setUserName(
          '${result.response?.displayName ?? ''}');
      await LocalStorageClass.setAuthenticate(true);
      await LocalStorageClass.setEmail(result.response?.email ?? '');
      await LocalStorageClass.setKycStatus(result.response?.kycStatus ?? '');
      await LocalStorageClass.setGender(result.response?.gender ?? '');
      await LocalStorageClass.setDataBirth(result.response?.dateOfBirth ?? '');
      await LocalStorageClass.setId(result.response?.id ?? "");
      Provider.of<DashBoardViewModel>(context, listen: false).screenIndex = 2;
      Provider.of<DashBoardViewModel>(context, listen: false)
          .getAllFeeds(1, 10);
      Provider.of<LikesViewModel>(context, listen: false).getMyLikesList();
      Provider.of<ProfileViewModel>(context, listen: false).getProfileDetails();
    } else {
      alertPopup(context, result.message ?? "");
      //showSnackBarMessage(context, result.message ?? "");
    }
    notifyListeners();
  }
}
