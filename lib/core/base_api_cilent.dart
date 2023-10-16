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
}
