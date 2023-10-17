import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/view/widget/appbar_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';
class PravicyPolicyScreen extends StatefulWidget {
   PravicyPolicyScreen({super.key});

  @override
  State<PravicyPolicyScreen> createState() => _PravicyPolicyScreenState();
}

class _PravicyPolicyScreenState extends State<PravicyPolicyScreen> {
 WebViewController? controller;


  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(title: "Pravicy Policy"),
      body: Column(children: [
        // Expanded(
        //     child: WebView(
        //       initialUrl: 'https://www.example.com', // Replace with your desired URL
        //       javascriptMode: JavascriptMode.unrestricted,
        //       onWebViewCreated: (WebViewController webViewController) {
        //         controller = webViewController;
        //       },
        //     ),
        //   ),
      

      ],
      ),
    );
  }
}