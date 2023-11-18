import 'dart:io';

import 'package:the_bharat_news_app/models/Entity/account_delete_entity.dart';

import '../models/Entity/adding_preferences_entity.dart';
import '../models/Entity/get_profile_entity.dart';
import '../models/Entity/profile_entity.dart';
import '../models/response/account_delete_resp.dart';
import '../models/response/file_upload_res.dart';
import '../models/response/get_profile_resp.dart';

import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';
import '../models/response/profile_res.dart';

class ProfileRepository {
  
  final baseCilent = BaseApiClient();

   Future<ProfileRes> profile(ProfileEntity profileEntity) async {
    final response = await baseCilent.postCall(ApiConstants.profileUpdate,
        payload: profileEntity.toJson());
    return ProfileRes.fromJson(response);
  }

   Future<GetProfileResp> getProfile(GetProfileEntity getProfileEntity) async {
    final response = await baseCilent.postCall(ApiConstants.getProfile,
        payload: getProfileEntity.toJson());
    return GetProfileResp.fromJson(response);
  }
  
  Future<FileUploadResp> fileUpload(File image) async {
    try {
      final result =
          await baseCilent.fileUpload('user/fileUpload', image);
      return FileUploadResp.fromJson(result);
    }  catch (e) {
      print('catch exception is ${e.toString()}');
      return FileUploadResp();
    }
  }
   Future<AccountDeleteResp> accountDelete(AccountDeleteEntity accountDeleteEntity) async {
    final response = await baseCilent.postCall(ApiConstants.accountDeleteEndPoint,
        payload: accountDeleteEntity.toJson());
    return AccountDeleteResp.fromJson(response);
  }
}