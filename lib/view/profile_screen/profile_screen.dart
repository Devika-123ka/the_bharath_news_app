import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class ProfileScreen extends StatelessWidget with BaseContextHelpers{
  const ProfileScreen ({super.key});
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: AppColors.app_bgcolor,
   appBar: AppBar(
    backgroundColor: AppColors.white,
    leading: IconButton(
      onPressed: (){},
       icon:const Icon(Icons.arrow_back_outlined),
       color: AppColors.app_text_color),
    title: Text("My Profile",style: TextStyles.subtitle(),),
   ),
   body: Padding(
     padding:  EdgeInsets.symmetric(horizontal: 20),
     child: SingleChildScrollView(
       child: Card(
        color: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(20)),
        margin:const EdgeInsets.only(top: 25,left: 25,right: 25),
        
      //  child: ,
       ),
     ),
   ),
    
  );
}}