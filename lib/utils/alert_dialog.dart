import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';

import '../common/constants/app_colors.dart';
import '../view/dash_board/bottom_navigation_bar/report_popup_screen.dart';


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
dontrecomendedPopUp(BuildContext context,String message){
return showDialog(context: context, builder: (_){
  return AlertDialog(
    title: Text(message,style: TextStyles.body3(color:AppColors.menutextcolor ),),
    actions: [
            Center(
              child: TextButton(
                  onPressed: () async {
                   Navigator.pop(context);
                  },
                  child: Text(StringConstants.undoChanges.t(context),style: TextStyles.body2(color: AppColors.blue),)),
            ),]
    
  );
});


}
reportPopUp(BuildContext context){
return showDialog(context: context, builder: (_){
  return  AlertDialog(
    title: Text(StringConstants.reportNews.t(context)),
     content:ReportPopUpScreen()
     );
});
}