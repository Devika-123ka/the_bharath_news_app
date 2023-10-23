import 'package:flutter/material.dart';
class AdsScreen extends StatelessWidget {
  const AdsScreen({super.key, required this.addImageUrl});
  final String addImageUrl;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Container(
        child: Image.network(
          addImageUrl,
          fit: BoxFit.fitHeight,
          height: double.infinity,
          width: double.infinity,
          alignment: Alignment.center,
        ),
      ),
    ));
  }
}
