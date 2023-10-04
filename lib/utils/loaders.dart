import 'package:flutter/material.dart';

class Loaders {
  static void circularShowLoader() {
    const Dialog(child: Center(child: CircularProgressIndicator()));
  }

  static void circularHideLoader(BuildContext context) {
    Navigator.pop(context);
  }
}