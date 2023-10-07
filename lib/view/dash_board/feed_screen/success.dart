import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/view/dash_board/account_create_successful/account_sucessful.dart';

class SuccessFull extends StatelessWidget {
  SuccessFull({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AccountSuccess(
        images:"assets/images/right.jpg",
          title_Success: "Account created successfully",
          subtitle_scuess: "You can edit anytime if you need.",
          bottom_help: "Need help? Email:",
          email_help: " help@thebharatnews.in"),
    );
  }
}
