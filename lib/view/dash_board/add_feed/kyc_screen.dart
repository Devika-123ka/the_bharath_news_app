import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/link.dart';
import '../../widget/drop_down_component.dart';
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
   TextEditingController aadhaarNumberController = TextEditingController();
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    backgroundColor: AppColors.app_bgcolor,
    appBar:
       AppBar(title: Padding(
        padding: const EdgeInsets.all(30),
        child: Text(StringConstants.kYCCheck.t(context),
        style: TextStyles.subtitle(),),
      ),
leading: InkWell(
  onTap: () {
    Navigator.pushNamed(context, RouteList.homeScreen);
  },
  child: Icon(Icons.arrow_back)),
      backgroundColor: AppColors.white,
      ),
    // appBar: 
    // AppBarWidget(title: StringConstants.kYCCheck.t(context),),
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
                          Text(StringConstants.aboutKYC.t(context),
                          style: TextStyles.body4(fontSize: 13),textAlign: TextAlign.center,)
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                 left:MediaQuery.of(context).size.width*0.05,
                top: MediaQuery.of(context).size.width*0.02,
                  child: Text(StringConstants.kYC.t(context),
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
                    Text(StringConstants.aadhaarNumber.t(context),style: TextStyles.body4(),),
                    Link(
                    target: LinkTarget.self,
                    uri: Uri.parse("https://apps.google.com/meet/"),
                    builder: (BuildContext context,
                            Future<void> Function()? followLink) =>
                        InkWell(
                          onTap: followLink,
                          child: Text(
                                StringConstants.privacyPolicy.t(context),
                                style:TextStyles.body4(
                                    decoration: TextDecoration.underline,
                                    decorationColor: AppColors.blue,
                                    color: AppColors.blue,
                                    fontSize: 14
                                  ), )
                                
                          ),
                        ),
                  
                  ],
                ),
              ),
            InputTextField(
              controller:aadhaarNumberController ,
              validator: isValidAadharNumber,
                          isfilled: true,
                           fillcolor: AppColors.white,
                           inputFormatters: [
                            LengthLimitingTextInputFormatter(12),
                            FilteringTextInputFormatter.digitsOnly
                           ],
                              keyboardType: TextInputType.number,
                              hintText: StringConstants.aadharHintText.t(context),
                             contentPadding: EdgeInsets.symmetric(horizontal: 16),
                              hintstyle: TextStyles.body2(
                                  color: AppColors.sub_title_color.withOpacity(0.4)),
                              
                              enableBorderColor: AppColors.white,
                            ),
                addVertical(15),
               title(StringConstants.fullNameasperAadhaarcard.t(context)),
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
                                 Icon(Icons.person_outline_outlined),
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
               title(StringConstants.dateOfBirth.t(context)),
                addVertical(8), 
              InputTextField(
                              isfilled: true,
                              fillcolor: AppColors.white,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(10),
                                FilteringTextInputFormatter.singleLineFormatter
                              ],
                              keyboardType: TextInputType.phone,
                              hintText:StringConstants.dateOfBirthHintText.t(context),
                              hintstyle: TextStyles.body2(
                                  color: AppColors.sub_title_color.withOpacity(0.4)),
                              contentPadding: EdgeInsets.only(left: 20),
                              suffixIcon: Image.asset(ImageConstants.calender),
                              enableBorderColor: AppColors.white,
                            ), 
                             addVertical(15),
               title(StringConstants.gender.t(context)), 
               addVertical(8),
                CustomDropDown(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.app_bgcolor)
          ),
                items: <String>[
                  "Male",
                  'Female',
                  'Other'
                ].map<DropdownMenuItem<String>>((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(
                      category,
                      style: TextStyle(fontSize: 14),
                    ),
                  );
                }).toList(),
                hintText: StringConstants.gender.t(context),
                hintstyle: TextStyles.body2(
                    color: AppColors.sub_title_color.withOpacity(0.4), fontSize: 14)),
                             addVertical(15),
                   title(StringConstants.addressasperAadhaarcard.t(context)),
               addVertical(8),
               InputTextField(
                          isfilled: true,
                           fillcolor: AppColors.white,
                              keyboardType: TextInputType.name,
                              hintText: StringConstants.enterAddressHere.t(context),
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
          
          Navigator.pushNamed(context, RouteList.feedCreatingScreen);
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

