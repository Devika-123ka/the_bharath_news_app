import 'package:flutter/material.dart';

import '../common/constants/app_colors.dart';

class Loaders {
  static  circularShowLoader(context) {
    showDialog(
      barrierDismissible: false,
      context: context, builder: (context){
      return 
      Center(child: CircularProgressIndicator(
       backgroundColor: AppColors.app_bgcolor,
         color: AppColors.app_primary_color,));
    });
    // Dialog(child: Center(child: CircularProgressIndicator(color: AppColors.app_secondary_color,)));
  }

  static  circularHideLoader(BuildContext context) {
    Navigator.pop(context);
  }
}

