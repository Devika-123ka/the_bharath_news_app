import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/api_constants.dart';
import '../widget/text_field.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/validations/validate_mixin.dart';
import '../../view_model/auth_view_model.dart';
import '../dash_board/web_view_screen/web_view_screen.dart';
import '../widget/button.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';
import '../../common/constants/string_constants.dart';

// ignore: must_be_immutable
class LoginScreen extends StatelessWidget
    with BaseContextHelpers, ValidationMixins {
  LoginScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<AuthViewModel>(context);
    return SafeArea(
        child: Scaffold(
            backgroundColor: AppColors.app_bgcolor,
            body: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 40,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      addVertical(getSize(context).height * 0.1),
                      Text(
                        StringConstants.welcomeBack.t(context),
                        style: TextStyles.subtitle(),
                      ),
                      addVertical(16),
                      Text(
                        StringConstants.loginnScreentext1.t(context),
                        style: TextStyles.body2(
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      addVertical(26),
                      Padding(
                        padding: EdgeInsets.only(right: 30),
                        child: InputTextField(
                          validator: validatePhoneNumber,
                          controller: viewModel.phonenoController,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(10),
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          keyboardType: TextInputType.phone,
                          hintText: StringConstants.enterPhoneNumber.t(context),
                          suffixIcon: Icon(
                            Icons.clear,
                            color: AppColors.app_text_color,
                          ),
                          prefixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              addHorizontal(15),
                              addVertical(6),
                              Text(
                                "+91",
                                style: TextStyles.body2(),
                              ),
                              VerticalDivider(
                                thickness: 2,
                                color: AppColors.profilecolor,
                                endIndent: 6,
                                indent: 6,
                              )
                            ],
                          ),
                        ),
                      ),
                      addVertical(25),
                      Text(
                        StringConstants.loginnScreentext2.t(context),
                        style: TextStyles.body2(
                            fontWeight: FontWeight.w500, fontSize: 15),
                      ),
                      addVertical(8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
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
                                style: TextStyle(
                                    decoration: TextDecoration.underline,
                                    decorationThickness: 2,
                                    decorationColor: AppColors.sub_title_color,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.app_text_color)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Text(StringConstants.and.t(context),
                                style: TextStyles.body2(
                                    fontWeight: FontWeight.w500, fontSize: 15)),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => WedViewScreen(
                                            title: 'Terms And Conditions',
                                            uri:
                                                ApiConstants.termsandconditions,
                                          )));
                            },
                            child: Text(StringConstants.termsofUse.t(context),
                                style: TextStyle(
                                    decoration: TextDecoration.underline,
                                    decorationThickness: 2,
                                    decorationColor: AppColors.sub_title_color,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.app_text_color)),
                          ),
                        ],
                      ),
                      addVertical(30),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 40),
                          child: Button(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                viewModel.otpSent(context);
                              }
                            },
                            width: getSize(context).width * 0.6,
                            text: StringConstants.getOTP.t(context),
                            style: TextStyles.body1(
                                fontSize: 18,
                                color: AppColors.button_text_color),
                          ),
                        ),
                      ),
                      addVertical(15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(StringConstants.needHelpContactUS.t(context),
                              style: TextStyles.body4()),
                          Text(
                            StringConstants.loginScreenMail.t(context),
                            style: TextStyles.body4(
                                fontSize: 12,
                                color: AppColors.app_primary_color),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            )));
  }
}
