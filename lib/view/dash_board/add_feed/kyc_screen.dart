

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../widget/dateofbirth_component.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/constantdata.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/route_constant.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/validations/validate_mixin.dart';
import '../../../core/api_constants.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/kyc_detail_update_viewmodel.dart';
import '../../widget/bottom_navigation_bar_components.dart';
import '../../widget/drop_down_component.dart';
import '../../widget/text_field.dart';
import '../web_view_screen/web_view_screen.dart';

// ignore: must_be_immutable
class KycScreen extends StatelessWidget
    with BaseContextHelpers, ValidationMixins {
  KycScreen({super.key});
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final kycdetailviewmodel = Provider.of<KycDetailsUpdate>(context);
    return Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.all(30),
            child: Text(
              StringConstants.kYCCheck.t(context),
              style: TextStyles.subtitle(),
            ),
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
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(children: [
                  Card(
                    color: AppColors.white,
                    surfaceTintColor: AppColors.white,
                    elevation: 0.5,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    shadowColor: AppColors.border_color,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5.1, vertical: 16),
                      child: Align(
                        alignment: Alignment.center,
                        child: Column(
                          children: [
                            SvgPicture.asset(ImageConstants.aadharlogo),
                            addVertical(12),
                            Text(
                              StringConstants.aboutKYC.t(context),
                              style: TextStyles.body4(fontSize: 13),
                              textAlign: TextAlign.center,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                      left: MediaQuery.of(context).size.width * 0.05,
                      top: MediaQuery.of(context).size.width * 0.02,
                      child: Text(
                        StringConstants.kYC.t(context),
                        style: TextStyles.subtitle(
                            fontSize: 27,
                            color: AppColors.sub_title_color.withOpacity(0.2)),
                      ))
                ]),
                addVertical(20),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        StringConstants.aadhaarNumber.t(context),
                        style: TextStyles.body4(),
                      ),
                      InkWell(
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => WedViewScreen(
                                        title: 'Privacy Policy',
                                        uri: ApiConstants.privacyPolicy,
                                      ))),
                          child: Text(
                            StringConstants.privacyPolicy.t(context),
                            style: TextStyles.body4(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.blue,
                                color: AppColors.blue,
                                fontSize: 14),
                          )),
                    ],
                  ),
                ),
                InputTextField(
                  controller: kycdetailviewmodel.adarNoController,
                  onChange: (value) {
                               kycdetailviewmodel.adarNoController.value = TextEditingValue(
                                        text: _formatAadharNumber(value),
                  selection: TextSelection.collapsed(offset: _formatAadharNumber(value).length),
                );
                            },
                  validator: (value) {
                    if (value!.isEmpty) {
                      // String errortext = StringConstants
                      //     .pleaseenteryourAadharNumber
                      //     .t(context);
                      return StringConstants
                          .pleaseenteryourAadharNumber
                          .t(context);
                    } else if (RegExp(
                            r'^[2-9]{1}[0-9]{3}\\s[0-9]{4}\\s[0-9]{4}$')
                        .hasMatch(value)) {
                      return null;
                    } else{
                       return StringConstants.enterVaildAadharNumber.t(context);
                    }
                   
                  },
                  isfilled: true,
                  fillcolor: AppColors.white,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(14),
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
                  controller: kycdetailviewmodel.displayNameController,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return StringConstants.pleaseEnterYourName;
                    } else if (RegExp('[a-zA-Z]').hasMatch(value)) {
                     // if(value.length==4){
                     // value.split('');
                      //}
                      return null;
                    }

                    return StringConstants.pleaseEnterYourName.t(context);
                  },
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
                title(StringConstants.dateofBirthasperAadhaarcard.t(context)),
                addVertical(8),
                DateOfBirthComponent(
                    dateofbirthcontroller:
                        kycdetailviewmodel.dateOfBirthController,
                    fillcolor: AppColors.white,
                    enablebordercolor: AppColors.white,
                    hintstyle: TextStyles.body2(
                        color: AppColors.sub_title_color.withOpacity(0.4)),
                    contentpadding: EdgeInsets.only(left: 20)),
                addVertical(15),
                title(StringConstants.genderasperAadhaarcard.t(context)),
                addVertical(8),
                ValueListenableBuilder(
                    valueListenable: kycdetailviewmodel.gendervalueNotifier,
                    builder: (context, value, child) => CustomDropDown(
                          value: value,
                          items: constantData.gender
                              .map((e) => DropdownMenuItem<String>(
                                    child: Text(e),
                                    value: e,
                                  ))
                              .toList(),
                          hintText: StringConstants.gender.t(context),
                          hintstyle: TextStyles.body2(
                              color: AppColors.app_text_color, fontSize: 14),
                          onChanged: (v) {
                            kycdetailviewmodel.gendervalueNotifier.value =
                                v as String?;
                          },
                        )),
                addVertical(15),
                title(StringConstants.addressasperAadhaarcard.t(context)),
                addVertical(8),
                InputTextField(
                  controller: kycdetailviewmodel.addressController,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return StringConstants.pleaseenteryourAddress.t(context);
                    }
                    return null;
                  },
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
            if (_formKey.currentState!.validate()) {
              kycdetailviewmodel.addallKycDetails(context);

              // Navigator.pushNamed(context, RouteList.feedStepOne);
            }
          },
        ));
  }
   String _formatAadharNumber(String input) {
    input = input.replaceAll(RegExp(r'\D'), ''); // Remove non-digit characters
    final regex = RegExp(r'^(\d{0,4})(\d{0,4})(\d{0,4})(\d{0,4})');
    input = input.replaceAllMapped(
      regex,
      (Match match) {
        return "${match[1]} ${match[2]} ${match[3]} ${match[4]}";
      },
    );
    return input.trim();
  }


  Widget title(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(
        text,
        style: TextStyles.body4(),
      ),
    );
  }
}
