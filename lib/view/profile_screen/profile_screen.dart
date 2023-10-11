 import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:the_bharat_news_app/common/constants/route_constant.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../widget/drop_down_component.dart';
import '../../common/validations/validate_mixin.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/string_constants.dart';
import '../../core/api_mixin.dart';
import '../widget/button.dart';
import '../widget/text_field.dart';

class ProfileScreen extends StatelessWidget with BaseContextHelpers,ValidationMixins{
   ProfileScreen ({super.key});
   final _formKey = GlobalKey<FormState>();
  TextEditingController nameController=TextEditingController();
  TextEditingController emailController =TextEditingController();

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: AppColors.app_bgcolor,
   appBar: AppBar(
    backgroundColor: AppColors.white,
     leading:InkWell(onTap: (){
      context.goNamed('/otpScreen');
    },
    child: Icon(Icons.arrow_back_outlined,color: AppColors.app_text_color,)),
    title: Text(StringConstants.myProfile.t(context),style: TextStyles.subtitle(),),
   ),
    body: Form(
    key: _formKey,
     child: Padding(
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
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal:20),
                            child: InputTextField(
                              controller: nameController,
                              validator: validateFirstName,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(30),
                              ],
                              isfilled: true,
                              fillcolor: AppColors.app_bgcolor,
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
                              borderSide: BorderSide(color: AppColors.app_bgcolor)),
                            ),
                          ),
                            addVertical(20),
                   Padding(
                     padding: const EdgeInsets.symmetric(horizontal: 20),
                     child: InputTextField(
                           keyboardType: TextInputType.phone,
                           isfilled: true,
                           fillcolor: AppColors.profilecolor,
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
                            ),),
              addVertical(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: InputTextField(
                  controller: emailController,
                  validator:validateemail ,
                  isfilled: true,
                  fillcolor: AppColors.app_bgcolor,
                      keyboardType: TextInputType.emailAddress,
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
                        ), enableborder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: AppColors.app_bgcolor)
                      ),
                         
                    ),
                      ),
            addVertical(20),  
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 20),
               child: CustomDropDown(items:  <String>['MALE', 'FEMALE', 'OTHER',]
                          .map<DropdownMenuItem<String>>((String category) {
                               return DropdownMenuItem<String>(
                                      value: category,
                                         child: Text(
                                             category,
                             style: TextStyle(fontSize: 14),
                             
      ),
    );
  }).toList(), hintText: StringConstants.gender.t(context),
  hintstyle: TextStyles.body2(color: AppColors.app_text_color,fontSize: 14)),
             ),
            addVertical(20), 
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 20),
               child: InputTextField(
                        isfilled: true,
                        fillcolor: AppColors.app_bgcolor,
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
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 20),
               child: Container(
                height: getSize(context).height*0.06,
                   decoration: BoxDecoration(
                    color: AppColors.app_bgcolor,
                    borderRadius: BorderRadius.circular(30),
                   ),
                     child: Padding(
                     padding: const EdgeInsets.only(left: 20,right: 12),
                     child: InkWell(
                      onTap: (){},
                       child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(StringConstants.aboutUs.t(context),style: TextStyles.body2(),),
                          Icon(Icons.keyboard_arrow_right,color: AppColors.app_text_color,)
                        ],
                       ),
                     ),
                   ),
                       )
             ),
            addVertical(20),
              Padding(
               padding: const EdgeInsets.symmetric(horizontal: 20),
               child: Container(
                height: getSize(context).height*0.06,
                   decoration: BoxDecoration(
                    color: AppColors.app_bgcolor,
                    borderRadius: BorderRadius.circular(30),
                   ),
                   child: Padding(
                     padding: const EdgeInsets.only(left: 20,right: 12),
                     child: InkWell(
                      onTap: () {},
                       child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(StringConstants.fAQ.t(context),style: TextStyles.body2(),),
                          Icon(Icons.keyboard_arrow_right,color: AppColors.app_text_color,)
                        ],
                       ),
                     ),
                   ),
                     )
             ),
            addVertical(20)
             ],
           ),
               
         ),
       ),
     ),
      ),
   bottomNavigationBar: Container(
    color: AppColors.white,
    width: double.infinity,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 70,vertical: 30),
      child: Button(text: StringConstants.submit.t(context),
      style: TextStyles.body1(fontSize: 18,color: AppColors.white),
      onPressed: () {
        if(_formKey.currentState!.validate()){
           _formKey.currentState!.save();
                       context.go(RouteList.accountsuccess);
        }
      },
      ),
    ),
   ));}}
