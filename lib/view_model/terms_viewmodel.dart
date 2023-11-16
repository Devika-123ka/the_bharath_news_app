import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../common/constants/string_constants.dart';
import '../models/Entity/terms_entity.dart';
import '../repository/terms_repository.dart';
import '../utils/loaders.dart';
import '../utils/sucess_alert_dialog.dart';
import '../view/dash_board/web_view_screen/web_view_screen.dart';

class TermsViewModel extends ChangeNotifier {
  final termsrepository = TermsRepository(); 
    late InAppWebViewController inAppWebViewController;

   Future<void> termslistscreen(BuildContext context) async {
   
    Loaders.circularShowLoader(context);
//     var dio= Dio();
//     var body= {
//       "contentType":"Contact US"
// };
// var bdyresp= jsonEncode(body);
//     var response= await dio.post("http://3.109.145.116:3200/api/v1/user/getAppContentWithType",
//           options: Options(headers: {
//   'Content-Type': 'application/json'
// }), data: body);
    final result = await  termsrepository.termslist(TermsEntity(
      contentType: "terms"
    ));

    print(result);
    Loaders.circularHideLoader(context);
    if (result.status== 200) {
     // final value= json.encode(value);
      //Navigator.pop(context);
      _showWebView(context, result.response?.content??"");
      print("content message${result.response?.content??""}");
    } else {
      showSnackBarMessage(context, result.response?.contentType ?? "");
    }
  }
   void _showWebView(BuildContext context, String url) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WedViewScreen(title: StringConstants.privacyPolicy.t(context), uri: url,),
      ),
    );
  }
}