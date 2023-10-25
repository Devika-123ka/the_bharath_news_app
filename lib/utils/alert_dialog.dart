import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../common/constants/app_colors.dart';


alertPopup(BuildContext context,String message){
return showDialog(context: context, builder: (_){
  return AlertDialog(
    title: Text(message),
    actions: [
            TextButton(
                onPressed: () async {
                 Navigator.pop(context);
                },
                child: Text('OK')),]
    
  );
});
}
toastmessage(String message){
  return  Fluttertoast.showToast(
    fontSize: 16,
        backgroundColor: AppColors.app_text_color,textColor: AppColors.white,
        msg:message,gravity: ToastGravity.TOP);
}