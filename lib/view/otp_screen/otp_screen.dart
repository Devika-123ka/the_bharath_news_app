import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:pin_code_fields/pin_code_fields.dart';
import '../../common/constants/route_constant.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../widget/button.dart';

class OTPScreen extends StatelessWidget with BaseContextHelpers {
  const OTPScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              addVertical(20),
              CircleAvatar(
                backgroundColor: AppColors.white,
                radius: 20,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    
                  },
                  child: Icon(
                      Icons.arrow_back,
                      color: AppColors.app_text_color,
                    ),
                ),),
              // Container(
              //   decoration: BoxDecoration(
              //     shape: BoxShape.circle,
              //     color: AppColors.white,
              //   ),
              //   margin: EdgeInsets.all(10),
              //   child: InkWell(
              //     onTap: () {
              //       context.go(RouteList.loginScreen);
              //     },
              //     child: Icon(
              //       Icons.arrow_back,
              //       color: AppColors.app_text_color,
              //     ),
              //   ),
              // ),
              addVertical(25),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  StringConstants.verifyotp.t(context),
                  style: TextStyles.subtitle(),
                ),
              ),
              Card(
                elevation: 0,
                color: AppColors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusDirectional.circular(12)),
                child: Padding(
                  padding:
                       EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      addVertical(20),
                      Text(
                        StringConstants.enterotptitle.t(context),
                        style: TextStyles.body2(fontWeight: FontWeight.w500),
                      ),
                      addVertical(20),
                      PinCodeTextField(
                        
                        cursorColor: AppColors.border_color,
                        pastedTextStyle:TextStyles.body4(color: AppColors.border_color,fontSize: 32) ,
                        textStyle: TextStyles.body4(color: AppColors.border_color,fontSize: 30),
                        enablePinAutofill: false,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        appContext: context,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        keyboardType: TextInputType.number,
                        pinTheme: PinTheme(
                          activeBorderWidth: 0.5,
                          inactiveBorderWidth: 0.5,
                          selectedFillColor: AppColors.app_primary_color,
                          inactiveFillColor: AppColors.blue,
                           activeColor: AppColors.border_color,
                          disabledColor: AppColors.border_color,
                          selectedColor: AppColors.border_color,
                          inactiveColor: AppColors.border_color,
                          shape: PinCodeFieldShape.circle,
                          borderRadius: BorderRadius.circular(33),
                          fieldHeight: 65,
                          fieldWidth: 65,
                        ),
                        length: 4,
                        onCompleted: (v) {},
                        onChanged: (value) {},
                      ),
                      addVertical(10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Text(
                          //   StringConstants.idintreceivecode.t(context),
                          //   style: TextStyles.body2(),
                          // ),
                          InkWell(
                            onTap: () {},
                            child: Text(
                              StringConstants.resendCode.t(context),
                              style: TextStyles.body4(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.blue,
                                color: AppColors.blue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              addVertical(20),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  StringConstants.editPhoneNumber.t(context),
                  style: TextStyles.body4(
                    color: AppColors.border_color,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              addVertical(30),
              Center(
                child: Button(
                  width: getSize(context).width * 0.68,
                  text: StringConstants.verifyNow.t(context),
                  onPressed: () {
                    
                    Navigator.pushNamed(context, RouteList.homeScreen);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
