import 'package:flutter/material.dart';

class AppContentDetailsScreen extends StatelessWidget {
  final String content;
  final String title;
  const AppContentDetailsScreen({super.key,required this.content, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        title: Text(title),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
          children: [
              Text(content)
            ],
          ),
        ),
      ),
    );  }
}