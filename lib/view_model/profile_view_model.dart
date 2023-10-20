import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/core/api_constants.dart';
import 'package:the_bharat_news_app/data/local_storage.dart';
import 'package:the_bharat_news_app/models/response/profile_res.dart';

class ProfileViewModel extends ChangeNotifier {
  final id = LocalStorage.getId();
  final profileResponse = ProfileResponse();

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();

  Future<void> postProfileData() async {
    final url = '${ApiConstants.BaseUrl}${ApiConstants.profileUpdate}';

    var data = FormData.fromMap({
      // 'files': [
      //   await MultipartFile.fromFile('f7kxFVaGI/Australia (AU).png',
      //       filename: 'f7kxFVaGI/Australia (AU).png')
      // ],
      'id': '33ee616d-900c-423d-8a92-347f53496658',
      'displayName': nameController.text,
      'gender': 'Male',
      'dateOfBirth': dateOfBirthController.text,
      'roleType': 'user',
      'email': emailController.text,
    });

    var dio = Dio();
    var response = await dio.request(
      url,
      options: Options(
        method: 'POST',
      ),
      data: data,
    );

    if (response.statusCode == 200) {
      print(json.encode(response.data));
    } else {
      print(response.statusMessage);
    }
    notifyListeners();
  }
}
