import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/view/widget/appbar_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';
class PravicyPolicyScreen extends StatelessWidget {
   PravicyPolicyScreen({super.key});
WebViewController controller =WebViewController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(title: "Pravicy Policy"),
      body: Column(children: [
       WebViewWidget(controller: controller,
       
       )
      ],
      ),
    );
  }
}