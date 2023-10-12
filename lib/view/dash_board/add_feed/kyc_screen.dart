import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/route_constant.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/validations/validate_mixin.dart';
import '../../../core/api_mixin.dart';
import '../../widget/appbar_widget.dart';
import '../../widget/bottom_navigation_bar_components.dart';
import '../../widget/text_field.dart';

class KycScreen extends StatelessWidget with BaseContextHelpers,ValidationMixins{
   KycScreen({super.key});
   final _formKey = GlobalKey<FormState>();
   TextEditingController nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    backgroundColor: AppColors.app_bgcolor,
    appBar: AppBarWidget(title: "KYC Check"),
    body: Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Card(
                  color: AppColors.white,
                  surfaceTintColor: AppColors.white,
                  elevation: 0.5, 
                  shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(20)), 
                  shadowColor: AppColors.border_color,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal:5.1,vertical: 16),
                    child: Align(
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          SvgPicture.asset(ImageConstants.aadharlogo),
                          addVertical(12),
                          Text('KYC check is the mandatory process for verifying your\n information. Please fill all mandatory fields below.',
                          style: TextStyles.body4(fontSize: 13),textAlign: TextAlign.center,)
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                 left:MediaQuery.of(context).size.width*0.05,
                top: MediaQuery.of(context).size.width*0.02,
                  child: Text('KYC',
                style: TextStyles.subtitle(
                  fontSize: 27,
                  color: AppColors.sub_title_color.withOpacity(0.2)),))
                ]
              
              ),
              addVertical(20),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('*Aadhaar Number',style: TextStyles.body4(),),
                    Text(StringConstants.privacyPolicy.t(context),style:TextStyles.body4(
                                    decoration: TextDecoration.underline,
                                    decorationColor: AppColors.blue,
                                    color: AppColors.blue,
                                    fontSize: 14
                                  ), )
                  ],
                ),
              ),
            InputTextField(
                          isfilled: true,
                           fillcolor: AppColors.white,
                              keyboardType: TextInputType.emailAddress,
                              hintText: '0  0   0   0    |    0   0   0   0    |    0  0  0  0    ',
                             contentPadding: EdgeInsets.symmetric(horizontal: 16),
                              hintstyle: TextStyles.body2(
                                  color: AppColors.sub_title_color.withOpacity(0.4)),
                              
                              enableBorderColor: AppColors.white,
                            ),
                addVertical(15),
               title('Full name (as per Aadhaar card)'),
                addVertical(8),
               InputTextField(
                 controller:
                            nameController,
                              validator: validateFirstName,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(30),
                              ],
                              
                              isfilled: true,
                              fillcolor: AppColors.white,
                              keyboardType: TextInputType.name,
                              hintText: StringConstants.fullName.t(context),
                              hintstyle: TextStyles.body2(
                                  color: AppColors.sub_title_color.withOpacity(0.4)),
                              prefixIcon: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  addHorizontal(15),
                                  addVertical(6),
                                  Image.asset(ImageConstants.person,width: 18,height: 18,),
                                  VerticalDivider(
                                    thickness: 3,
                                    color: AppColors.app_text_color.withOpacity(0.5),
                                    endIndent: 6,
                                    indent: 6,
                                  ),
                                ],
                              ),
                              enableBorderColor: AppColors.white,
                            ),
                            addVertical(15),
               title('*Date of Birth (as per Aadhaar card)'),
                addVertical(8), 
              InputTextField(
                              isfilled: true,
                              fillcolor: AppColors.white,
                              keyboardType: TextInputType.phone,
                              hintText: ' D D - M M - Y Y Y Y ',
                              hintstyle: TextStyles.body2(
                                  color: AppColors.sub_title_color.withOpacity(0.4)),
                              contentPadding: EdgeInsets.only(left: 20),
                              suffixIcon: Image.asset(ImageConstants.calender),
                              enableBorderColor: AppColors.white,
                            ), 
                             addVertical(15),
               title('*Gender (as per Aadhaar card)'), 
               addVertical(8),
                InputTextField(
                              isfilled: true,
                              fillcolor: AppColors.white,
                              keyboardType: TextInputType.phone,
                              hintText: 'Select',
                              hintstyle: TextStyles.body2(
                                  color: AppColors.sub_title_color.withOpacity(0.4)),
                              contentPadding: EdgeInsets.only(left: 20),
                              suffixIcon: Icon(Icons.keyboard_arrow_down),
                              enableBorderColor: AppColors.white,
                            ), 
                             addVertical(15),
                   title('*Address (as per Aadhaar card)'),
               addVertical(8),
               InputTextField(
                          isfilled: true,
                           fillcolor: AppColors.white,
                              keyboardType: TextInputType.emailAddress,
                              hintText: 'Enter address here',
                              maxLines: 6,
                              contentPadding: EdgeInsets.all(20),
                              hintstyle: TextStyles.body2(
                                  color: AppColors.sub_title_color.withOpacity(0.4)),
                              
                              enableBorderColor: AppColors.white,
                            ), 
                addVertical(150)
            ],
          ),
        )),
    ),
       bottomNavigationBar: BottomNavigationButton(
          text: StringConstants.submit.t(context),
          onPressed: () {
         if(_formKey.currentState!.validate()){
          context.go(RouteList.feedStepTwo);
         }
          },
        )
   );
  }
  Widget title(String text){
     return Padding(
       padding: const EdgeInsets.only(left: 8),
       child: Text(text,style: TextStyles.body4(),),
     );
  }
}

