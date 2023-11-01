import 'dart:async';

import 'package:flutter/material.dart';
import '../../data/local_storage.dart';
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
    Future.delayed(Duration(seconds: 1), () async {
      await LocalStorage.getAuthenticate() == true
          ? Navigator.pushNamedAndRemoveUntil(
              context, RouteList.homeScreen, (route) => false)
          : Navigator.of(context).push(
              MaterialPageRoute(builder: (Contex) => SelectlanguagesScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.app_primary_color,
        body: Center(
          child: Image.asset(
            ImageConstants.logo,
            width: MediaQuery.of(context).size.width * 0.5,
          ),
        ));
  }
}
