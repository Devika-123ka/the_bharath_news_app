

import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/route_constant.dart';
import 'package:the_bharat_news_app/models/Entity/sent_otp_entity.dart';
import 'package:the_bharat_news_app/models/Entity/verify_otp_entity.dart';
import 'package:the_bharat_news_app/utils/alert_dialog.dart';
import 'package:the_bharat_news_app/view/widget/loader.dart';

import '../repository/auth_repository.dart';

class AuthViewModel with ChangeNotifier {
  final _authRepository = AuthRepository();
  TextEditingController phonenoController= TextEditingController();
 
  String? otpValue;
  Future<void> otpSent(BuildContext context) async{
    showLoader("Login........", context);
    final result=await _authRepository.sentOtp(SentOtpEntity(phoneNumber: phonenoController.text));
    hideLoader(context);
    if(result.status==200){
      showSnackBarMessage(context, result.message??"");
     Navigator.pushNamed(context, RouteList.otpScreen);
    }else{
      showSnackBarMessage(context, result.message??"");

    }
    notifyListeners();
  }
  
   Future<void> verifyOtpSent(BuildContext  context)async{
   showLoader("Otp Sent.............", context);
   final result= await _authRepository.verifyOtp(VerifyOtpEntity(phoneNumber: phonenoController.text,otp:otpValue ));
   hideLoader(context);
    if(result.status==200){
    showSnackBarMessage(context, result.message ??"");
    Navigator.pushNamedAndRemoveUntil(context, RouteList.homeScreen, (route) => false);
   }else{
    showSnackBarMessage(context, result.message??"");
   }
   notifyListeners();
   }
}