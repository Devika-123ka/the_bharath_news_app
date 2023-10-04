import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/models/response/user_details_res.dart';
import 'package:the_bharat_news_app/repository/sample_repository.dart';

class SampleViewModel with ChangeNotifier {
  final repository = SampleRepository();
  UserInfo? details;

  Future<void> userDetail(BuildContext context) async {
    //  Loaders.circularShowLoader();
    final result = await repository.userDetails();
    print("signup values$result");
   // Loaders.circularHideLoader(context);
    details = result;
    notifyListeners();
  }
}
