import 'package:flutter/material.dart';
import 'create_feed_login_screen.dart';


class AddFeedScreen extends StatelessWidget {
  const AddFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:
       CreatingFeedLoginScreen(),
      ),
    );
  }
}
