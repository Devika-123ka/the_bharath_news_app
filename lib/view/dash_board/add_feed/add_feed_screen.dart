import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/view/dash_board/add_feed/all_notification/feed_creating_screen.dart';
import 'create_feed_login_screen.dart';


class AddFeedScreen extends StatelessWidget {
  const AddFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:FeedCreatingScreen()
       // CreatingFeedLoginScreen(),
      ),
    );
  }
}
