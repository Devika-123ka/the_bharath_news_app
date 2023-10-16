import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:the_bharat_news_app/data/local_storage.dart';
import '../../common/constants/route_constant.dart';
import '../select_languages/select_languages.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    Future.delayed(Duration(seconds: 5), () async {
      await LocalStorage.getAuthenticate() == false
          ? Navigator.of(context).push(
              MaterialPageRoute(builder: (Contex) => SelectlanguagesScreen()))
          : Navigator.pushNamedAndRemoveUntil(
              context, RouteList.homeScreen, (route) => false);
    });
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: SystemUiOverlay.values);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.app_primary_color,
        body: Padding(
          padding: const EdgeInsets.only(top: 60),
          child: Center(
            child: Container(
              child: Image.asset(ImageConstants.logo),
            ),
          ),
        ));
  }
}
