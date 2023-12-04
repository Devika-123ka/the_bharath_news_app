import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../models/response/faq_resp.dart';
import '../view/dash_board/web_view_screen/app_content_screen.dart';
import '../models/Entity/terms_entity.dart';
import '../repository/terms_repository.dart';
import '../utils/loaders.dart';
import '../utils/sucess_alert_dialog.dart';

class TermsViewModel extends ChangeNotifier {
  final termsrepository = TermsRepository();
  late InAppWebViewController inAppWebViewController;
  List<FaqResponse>? faqresponsedata;
  TermsViewModel() {
    faqQuestionList();
  }
  Future<void> termslistscreen(BuildContext context) async {
    Loaders.circularShowLoader(context);
    final result =
        await termsrepository.termslist(TermsEntity(contentType: "terms"));

    print(result);
    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => AppContentDetailsScreen(
                  content: result.response?.content ?? "",
                  title: StringConstants.termsAndConditions.t(context),
                )),
      );

      print("content message${result.response?.content ?? ""}");
    } else {
      showSnackBarMessage(context, result.response?.contentType ?? "");
    }
  }

  Future<void> aboutusData(BuildContext context) async {
    Loaders.circularShowLoader(context);
    final result =
        await termsrepository.aboutusList(TermsEntity(contentType: "About US"));

    print(result);
    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => AppContentDetailsScreen(
                  content: result.response?.content ?? "",
                  title: StringConstants.aboutUs.t(context),
                )),
      );

      print("content message${result.response?.content ?? ""}");
    } else {
      showSnackBarMessage(context, result.response?.contentType ?? "");
    }
  }

  Future<void> pravicypolicyData(BuildContext context) async {
    Loaders.circularShowLoader(context);
    final result = await termsrepository
        .aboutusList(TermsEntity(contentType: "Privacy Policy"));

    print(result);
    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => AppContentDetailsScreen(
                  content: result.response?.content ?? "",
                  title: StringConstants.privacyPolicy.t(context),
                )),
      );

      print("content message${result.response?.content ?? ""}");
    } else {
      showSnackBarMessage(context, result.response?.contentType ?? "");
    }
  }

  Future<void> contactusData(BuildContext context) async {
    Loaders.circularShowLoader(context);
    final result = await termsrepository
        .aboutusList(TermsEntity(contentType: "Contact US"));

    print(result);
    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => AppContentDetailsScreen(
                  content: result.response?.content ?? "",
                  title: StringConstants.contactUs.t(context),
                )),
      );

      print("content message${result.response?.content ?? ""}");
    } else {
      showSnackBarMessage(context, result.response?.contentType ?? "");
    }
  }

  Future<void> faqQuestionList() async {
    final result = await termsrepository.faqList();

    print(result);

    if (result.status == 200) {
      faqresponsedata = result.response ?? [];
    } else {}
  }
}
