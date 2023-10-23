import 'package:dio/dio.dart';
import 'package:the_bharat_news_app/models/Entity/get_profile_entity.dart';
import 'package:the_bharat_news_app/models/response/get_profile_resp.dart';

import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';
import '../models/response/profile_res.dart';

class ProfileRepository {
  
  final baseCilent = BaseApiClient();

   Future<ProfileRes> profile(FormData? data) async {
    final response = await baseCilent.postCall(ApiConstants.profileUpdate,
        payload: data);
    return ProfileRes.fromJson(response);
  }
   Future<GetProfileResp> getProfile(GetProfileEntity getProfileEntity) async {
    final response = await baseCilent.postCall(ApiConstants.getProfile,
        payload: getProfileEntity.toJson());
    return GetProfileResp.fromJson(response);
  }
}