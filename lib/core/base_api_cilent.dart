import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';

import 'api_constants.dart';

class BaseApiClient {
  late final Dio client = Dio(
    BaseOptions(
      baseUrl: ApiConstants.BaseUrl,
    ),
  );

  Future<dynamic> getCall(
    String url,
  ) async {
    final accessToken = "";
    try {
      var respone = await client.get(url,
          options: Options(headers: {
            'Content-Type': ApiConstants.contentType,
            'x-access-token': '$accessToken',
          }));
      return respone.data;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<dynamic> postCall(
    String url, {
    dynamic payload,
  }) async {
    final accessToken = "";
    var headersPayload = {
      'Content-Type': ApiConstants.contentType,
       'x-access-token': '$accessToken',
    };
    if (accessToken.isEmpty) {
      headersPayload.remove("x-access-token");
    }

    try {
      var respone = await client.post(url,
          options: Options(headers: headersPayload), data: payload);
      return respone.data;
    } catch (e) {
      print(e);
    }
  }


  Future<dynamic> fileUpload(String api, File imageFile) async {
    String fileName = imageFile.path.split('/').last;

    FormData data = FormData.fromMap({
      'file': await MultipartFile.fromFile(imageFile.path,
          filename: fileName,),
    });
    try {
      var request = await client
          .post(
            api,
            data: data,
          );

      return request.data;
    } catch (e){
      print(e);
    }
  }
}
