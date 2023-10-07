import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../widget/button.dart';
import '../widget/text_field.dart';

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
    title: Text(StringConstants.myProfile.t(context),style: TextStyles.subtitle(),),
   ),
   body: Padding(
     padding:  EdgeInsets.symmetric(horizontal: 20,vertical: 20),
     child: SingleChildScrollView(
       child: Container(
           width: getSize(context).width*0.9,
           decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color:AppColors.app_bgcolor)
           ),
         child: Column(
         
           children: [
             Stack(
                   clipBehavior: Clip.none,
                           children: [
                             Container(
                              margin: EdgeInsets.all(6),
                               width: double.infinity,
                              height: 140,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: AppColors.app_bgcolor),
                              color: AppColors.profilecolor,
                             ),),
                            Positioned(
                              bottom: -44,
                              left: 124,
                               child: Center(
                                 child: CircleAvatar(
                                 radius: 50,
                                 backgroundColor: AppColors.app_bgcolor,
                                child: Image.asset(ImageConstants.camera),
                                 ),
                               ),
                             ), 
                        addVertical(20),
                       ],),
                       addVertical(60),
                        Container(
                height: getSize(context).height*0.06,
                width: getSize(context).width*0.8,
                decoration: BoxDecoration(
                  color: AppColors.app_bgcolor,
                  borderRadius: BorderRadius.circular(30)
                ),
                  child:  InputTextField(
                    keyboardType: TextInputType.name,
                      hintText: StringConstants.fullName.t(context),
                      hintstyle: TextStyles.body2(color: AppColors.sub_title_color),
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                         addHorizontal(15),
                         addVertical(6),
                         Icon(Icons.person_outline_outlined),
                        VerticalDivider(thickness:2,color:AppColors.app_bgcolor,endIndent: 6,indent: 6,),
                          ],   
                            ),              
                    enableborder: OutlineInputBorder(borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none),
                  ),
                ),
                addVertical(20),
                 Container(
            width: getSize(context).width*0.8,
            decoration: BoxDecoration(
              color: AppColors.profilecolor,
              borderRadius: BorderRadius.circular(30)
            ),
              child: InputTextField(
                    keyboardType: TextInputType.phone,
                      hintText: '9121466719',
                      hintstyle: TextStyles.body2(color: AppColors.app_text_color),
                      suffixIcon:const Icon(Icons.lock_outlined,color: AppColors.app_text_color,),
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                         addHorizontal(15),
                         addVertical(6),
                          Text(
                            "+91",
                            style: TextStyles.body2(),
                          ),
                      VerticalDivider(thickness:2,color:AppColors.app_bgcolor,endIndent: 6,indent: 6,)
                        ],
                      ),
                    enableborder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: AppColors.profilecolor)
                    ),
                  ),
            ),
            addVertical(20),
            Container(
            width: getSize(context).width*0.8,
            decoration: BoxDecoration(
              color: AppColors.app_bgcolor,
              borderRadius: BorderRadius.circular(30)
            ),
              child: InputTextField(
                    keyboardType: TextInputType.phone,
                      hintText: StringConstants.email.t(context),
                      hintstyle: TextStyles.body2(color: AppColors.sub_title_color),
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                         addHorizontal(15),
                         addVertical(6),
                          Icon(Icons.email_outlined,color: AppColors.app_text_color,),
                      VerticalDivider(thickness:2,color:AppColors.app_bgcolor,endIndent: 6,indent: 6,)
                        ],
                      ),
                    enableborder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: AppColors.app_bgcolor)
                    ),
                  ),
            ),
          addVertical(20),  
           Container(
            width: getSize(context).width*0.8,
            decoration: BoxDecoration(
              color: AppColors.app_bgcolor,
              borderRadius: BorderRadius.circular(30)
            ),
              child: InputTextField(
                    keyboardType: TextInputType.phone,
                      hintText: StringConstants.gender.t(context),
                      hintstyle: TextStyles.body2(color: AppColors.sub_title_color),
                      contentPadding: EdgeInsets.only(left: 20),
                      suffixIcon: Icon(Icons.keyboard_arrow_down),
                    enableborder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: AppColors.app_bgcolor)
                    ),
                  ),
            ),
          addVertical(20), 
           Container(
            width: getSize(context).width*0.8,
            decoration: BoxDecoration(
              color: AppColors.app_bgcolor,
              borderRadius: BorderRadius.circular(30)
            ),
              child: InputTextField(
                    keyboardType: TextInputType.phone,
                      hintText: StringConstants.dateOfBirth.t(context),
                      hintstyle: TextStyles.body2(color: AppColors.sub_title_color),
                      contentPadding: EdgeInsets.only(left: 20),
                      suffixIcon: Icon(Icons.calendar_today_outlined),
                    enableborder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: AppColors.app_bgcolor)
                    ),
                  ),
            ),
          addVertical(20),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(StringConstants.settings.t(context),style:TextStyles.body2(),),
            )) , 
           addVertical(20),
           Container(
            width: getSize(context).width*0.8,
            decoration: BoxDecoration(
              color: AppColors.app_bgcolor,
              borderRadius: BorderRadius.circular(30)
            ),
              child: InputTextField(
                    keyboardType: TextInputType.phone,
                      hintText: StringConstants.aboutUs.t(context),
                      hintstyle: TextStyles.body2(color: AppColors.sub_title_color),
                      contentPadding: EdgeInsets.only(left: 20),
                      suffixIcon: Icon(Icons.keyboard_arrow_right),
                    enableborder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: AppColors.app_bgcolor)
                    ),
                  ),
            ),
          addVertical(20),
           Container(
            width: getSize(context).width*0.8,
            decoration: BoxDecoration(
              color: AppColors.app_bgcolor,
              borderRadius: BorderRadius.circular(30)
            ),
              child: InputTextField(
                    keyboardType: TextInputType.phone,
                      hintText: StringConstants.fAQ.t(context),
                      hintstyle: TextStyles.body2(color: AppColors.sub_title_color),
                      contentPadding: EdgeInsets.only(left: 20),
                      suffixIcon: Icon(Icons.keyboard_arrow_right),
                    enableborder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: AppColors.app_bgcolor)
                    ),
                  ),
            ),
          addVertical(20)
           ],
         ),
       ),
     ),
   ),
   bottomNavigationBar: Stack(
     clipBehavior: Clip.none,
                           children: [
                             Container(
                               width: double.infinity,
                              height: 100,
                              decoration: BoxDecoration(
                              color: AppColors.white,
                             ),),
                            Positioned(
                              top: 18,
                              left: 74,
                               child: Center(
                                 child: Button(text: StringConstants.submit.t(context),
                                 style: TextStyles.body1(fontSize: 18,color: AppColors.white),
                                 width: getSize(context).width*0.6,)
                               ),
                             ), 
                        addVertical(20),
                       ],

   ), 
  );
}}