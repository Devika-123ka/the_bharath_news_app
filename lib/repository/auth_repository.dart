import 'package:the_bharat_news_app/core/api_constants.dart';
import 'package:the_bharat_news_app/models/Entity/verify_otp_entity.dart';
import 'package:the_bharat_news_app/models/response/verify_otp_resp.dart';

import '../core/base_api_cilent.dart';
import '../models/Entity/sent_otp_entity.dart';
import '../models/response/sent_otp_resp.dart';

class AuthRepository {
  final baseCilent = BaseApiClient();

  Future<SentOtpResp> sentOtp(SentOtpEntity sentOtpEntity) async {
    final response = await baseCilent.postCall(ApiConstants.sentOtpEndpoint,
        payload: sentOtpEntity.toJson());
    return SentOtpResp.fromJson(response);
  }

  Future<VerifyOtpResp> verifyOtp(VerifyOtpEntity verifyOtpEntity) async {
    final verifyResponse = await baseCilent.postCall(
        ApiConstants.verifyOtpEndpoint,
        payload: verifyOtpEntity.toJson());
    return VerifyOtpResp.fromJson(verifyResponse);
  }
}
