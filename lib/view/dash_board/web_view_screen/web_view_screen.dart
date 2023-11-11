import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/app_colors.dart';
import '../../../view_model/terms_viewmodel.dart';
import '../../widget/appbar_widget.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

// ignore: must_be_immutable
class WedViewScreen extends StatelessWidget {
  final String uri;
  final String title;
  WedViewScreen({super.key, required this.uri, required this.title});

  double progress = 0;

 // late InAppWebViewController inAppWebViewController;

  @override
  Widget build(BuildContext context) {
      final teremviewModel = Provider.of<TermsViewModel>(context);
    return Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        appBar: AppBarWidget(title: title),
        body: Stack(
          children: [
            InAppWebView(
              initialUrlRequest: URLRequest(
                url: Uri.parse(Uri.encodeFull(uri)),
              ),
            
              onWebViewCreated: (controller) {
                teremviewModel.inAppWebViewController = controller;
                print("Erroruriljdnc${Uri.encodeFull(uri)}}");
//teremviewModel.termslistscreen(context);
               
              },
              onLoadError: (controller, url, code, message) {
                print("Error: $message");
                 print("urlError: $url");
                  print("codeError: $code");
                 teremviewModel.termslistscreen(context);

              },
            ),
          ],
        ));
  }
}
