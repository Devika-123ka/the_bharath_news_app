import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view_model/terms_viewmodel.dart';
import '../widget/text_field.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/validations/validate_mixin.dart';
import '../../core/api_constants.dart';
import '../../core/api_mixin.dart';
import '../../view_model/auth_view_model.dart';
import '../dash_board/web_view_screen/web_view_screen.dart';
import '../widget/button.dart';

// ignore: must_be_immutable
class LoginScreen extends StatelessWidget
    with BaseContextHelpers, ValidationMixins {
  LoginScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<AuthViewModel>(context);
     final teremviewModel = Provider.of<TermsViewModel>(context);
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
                      addVertical(getSize(context).height * 0.12),
                      Text(
                        StringConstants.welcomeBack.t(context),
                        style: TextStyles.subtitle(),
                      ),
                      addVertical(16),
                      Text(
                        StringConstants.loginnScreentext1.t(context),
                        style: TextStyles.body2(
                            fontWeight: FontWeight.w400,
                            color: AppColors.app_text_color.withOpacity(0.8)),
                      ),
                      addVertical(32),
                      Padding(
                        padding: EdgeInsets.only(right: 30),
                        child: InputTextField(
                          onChange: (value) {
                            viewModel.checkAndHideKeyboard();
                          },
                          focusNode: viewModel.focusNode,
                          fillcolor: AppColors.white,
                          validator:(value) {
                                 if (value!.isEmpty) {
                                 return  StringConstants.pleaseEnterYourMobileNumber.t(context);
                              } else if ( RegExp('^[\+]?[(]?[0-9]{3}[)]?[-\s\.]?[0-9]{3}[-\s\.]?[0-9]{4,6}\$')
                                  .hasMatch(value)) {
                               
                            return null;
                             }
                              return StringConstants.enterVaildMobileNumber.t(context);
                             } ,
                          controller: viewModel.phonenoController,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(10),
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          keyboardType: TextInputType.phone,
                          hintText: StringConstants.enterPhoneNumber.t(context),
                          hintstyle: TextStyles.body4(
                              color: AppColors.app_text_color.withOpacity(0.5)),
                          suffixIcon: InkWell(
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            enableFeedback: false,
                            onTap: () {
                              viewModel.phonenoController.clear();
                            },
                            child: Icon(
                              Icons.clear,
                              color: AppColors.app_text_color,
                            ),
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
                          enableBorderColor:
                              AppColors.border_color.withOpacity(0.5),
                        ),
                      ),
                      addVertical(25),
                      RichText(
                        text: TextSpan(
                          children: <TextSpan>[
                            TextSpan(
                              text:
                                  StringConstants.loginnScreentext2.t(context),
                              style: TextStyles.body2(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  color: AppColors.app_text_color),
                            ),
                          ],
                        ),
                      ),
                      addVertical(8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                   teremviewModel.termslistscreen(context);
                            },
                            // Navigator.push(
                            //     context,
                            //     MaterialPageRoute(
                            //         builder: (context) => WedViewScreen(
                            //               title: StringConstants.privacyPolicy
                            //                   .t(context),
                            //               uri: ApiConstants.privacyPolicy,
                            //             ))),
                            child: Text(
                              StringConstants.privacyPolicy.t(context),
                              style: TextStyles.body4(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration.underline,
                                  color:
                                      AppColors.app_text_color.withOpacity(0.9),
                                  decorationColor: AppColors.sub_title_color),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Text(StringConstants.and.t(context),
                                style: TextStyles.body2(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                    color: AppColors.app_text_color
                                        .withOpacity(0.8))),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => WedViewScreen(
                                            title: StringConstants
                                                .termsAndConditions
                                                .t(context),
                                            uri:
                                                ApiConstants.termsandconditions,
                                          )));
                            },
                            child: Text(
                              StringConstants.termsofUse.t(context),
                              style: TextStyles.body4(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration.underline,
                                  color:
                                      AppColors.app_text_color.withOpacity(0.9),
                                  decorationColor: AppColors.sub_title_color),
                            ),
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
                      addVertical(27),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                          ),
                          child: Row(
                            //mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: StringConstants.needHelpContactUs
                                      .t(context),
                                  style: TextStyles.body4(
                                      color: AppColors.app_text_color
                                          .withOpacity(0.8)),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: StringConstants.loginScreenMail
                                          .t(context),
                                      style: TextStyles.body4(
                                          fontSize: 12,
                                          color: AppColors.app_primary_color),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ))),
    );
  }
}
