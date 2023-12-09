import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../../../view_model/terms_viewmodel.dart';
import '../../../common/constants/constantdata.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/route_constant.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/validations/validate_mixin.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/profile_view_model.dart';
import '../../widget/dateofbirth_component.dart';
import '../../widget/drop_down_component.dart';
import '../../widget/logout_dailog.dart';
import '../../widget/text_field.dart';
import 'profile_coverpic_widget.dart';

// ignore: must_be_immutable
class ProfileScreen extends StatelessWidget
    with BaseContextHelpers, ValidationMixins {
  ProfileScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final profileViewModel = Provider.of<ProfileViewModel>(context);
    final termsViewModel = Provider.of<TermsViewModel>(context);
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return WillPopScope(
      onWillPop: () => dashBoardViewModel.screensBackAction(),
      child: Scaffold(
          backgroundColor: AppColors.app_bgcolor,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            automaticallyImplyLeading: false,
            title: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    StringConstants.myProfile.t(context),
                    style: TextStyles.subtitle(),
                  ),
                  InkWell(
                    onTap: () {
                       if (profileViewModel.readonly==false){
              if (_formKey.currentState!.validate()) {
                profileViewModel.imageFileList.isEmpty
                    ? profileViewModel.coverImgList.isEmpty
                        ? profileViewModel.profileUpdate(context)
                        : profileViewModel.coverImg(context)
                    : profileViewModel.uploadProfilePic(context);
              } profileViewModel.readonly==true? dashBoardViewModel.toggleBottomNavigationBar():dashBoardViewModel.toggleBottomNavigationBar();
              }else{
                profileViewModel.togglereadonly();
              profileViewModel.readonly==true? dashBoardViewModel.toggleBottomNavigationBar():dashBoardViewModel.toggleBottomNavigationBar();
              }
                    },
                    child: Text(
                       profileViewModel.readonly==false? StringConstants.save.t(context):StringConstants.edit.t(context),
                      style: TextStyles.body2(),
                    ),
                  ),

                ],
              ),
            ),
          ),
          body: Form(
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: SingleChildScrollView(
                child: Container(
                  width: getSize(context).width * 0.9,
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.app_bgcolor)),
                  child: Column(
                    children: [
                      ProfileCoverPicWidget(),
                      addVertical(60),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            titleHeading(
                              StringConstants.fullName.t(context),
                            ),
                            InputTextField(
                              controller: profileViewModel.profilenameController,
                              readOnly: profileViewModel.readonly==true?true:false,
                              canRequestFocus:profileViewModel.readonly==true?false:true,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return StringConstants.pleaseEnterYourName
                                      .t(context);
                                } else if (RegExp('[a-zA-Z]').hasMatch(value)) {
                                  return null;
                                }
                                return StringConstants.pleaseEnterYourName
                                    .t(context);
                              },
                              isfilled: true,
                              fillcolor: AppColors.app_bgcolor,
                              keyboardType: TextInputType.name,
                              hintText: StringConstants.fullName.t(context),
                              hintstyle: TextStyles.body4(
                                  color: AppColors.app_text_color
                                      .withOpacity(0.5)),
                              prefixIcon: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  addHorizontal(15),
                                  addVertical(6),
                                  Icon(Icons.person_outline_outlined),
                                  VerticalDivider(
                                    thickness: 2,
                                    color: AppColors.border_color,
                                    endIndent: 6,
                                    indent: 6,
                                  ),
                                ],
                              ),
                              enableBorderColor: AppColors.app_bgcolor,
                            ),
                            addVertical(20),
                            titleHeading(
                              StringConstants.mobile.t(context),
                            ),
                            InputTextField(
                              canRequestFocus: false,
                              controller: profileViewModel.phonenoController,
                              keyboardType: TextInputType.phone,
                              isfilled: true,
                              fillcolor: AppColors.profilecolor,
                              hintText:
                                  StringConstants.enterPhoneNumber.t(context),
                              readOnly: true,
                              hintstyle: TextStyles.body2(
                                  color: AppColors.app_text_color),
                              suffixIcon: const Icon(
                                Icons.lock_outlined,
                                color: AppColors.border_color,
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
                                    color: AppColors.border_color,
                                    endIndent: 6,
                                    indent: 6,
                                  )
                                ],
                              ),
                              enableBorderColor: AppColors.profilecolor,
                            ),
                            addVertical(10),
                            titleHeading(StringConstants.email.t(context)),
                            InputTextField(
                              readOnly:profileViewModel.readonly==true?true:false,
                               canRequestFocus:profileViewModel.readonly==true?false:true ,
                              controller: profileViewModel.profileemailController,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return StringConstants.pleaseEnterYourEmail
                                      .t(context);
                                } else if (RegExp(
                                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                    .hasMatch(value)) {
                                  return null;
                                }
                                return StringConstants.enterVaildEmail
                                    .t(context);
                              },
                              isfilled: true,
                              fillcolor: AppColors.app_bgcolor,
                              keyboardType: TextInputType.emailAddress,
                              hintText: StringConstants.email.t(context),
                              hintstyle: TextStyles.body4(
                                  color: AppColors.app_text_color
                                      .withOpacity(0.5)),
                              prefixIcon: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  addHorizontal(15),
                                  addVertical(6),
                                  Icon(
                                    Icons.email_outlined,
                                    color: AppColors.border_color,
                                  ),
                                  VerticalDivider(
                                    thickness: 2,
                                    color: AppColors.border_color,
                                    endIndent: 6,
                                    indent: 6,
                                  )
                                ],
                              ),
                              enableBorderColor: AppColors.app_bgcolor,
                            ),
                            addVertical(10),
                            titleHeading(StringConstants.gender.t(context)),
                            ValueListenableBuilder(
                                valueListenable:
                                    profileViewModel.profileemailController,
                                builder: (context, value, child) =>
                                    IgnorePointer(
                                      ignoring: profileViewModel.readonly==true,
                                      child: CustomDropDown(
                                        bgcolor: AppColors.app_bgcolor,
                                        value: value,
                                        items://profileViewModel.readonly==true?
                                        constantData.gender
                                            .map((e) => DropdownMenuItem<String>(
                                                  child: Text(
                                                    e,
                                                    style: TextStyles.body2(),
                                                  ),
                                                  value: e,
                                                ))
                                            .toList(),
                                        hintText: StringConstants.selectGender
                                            .t(context),
                                        onChanged:profileViewModel.readonly==false? (v) {
                                          profileViewModel.profilegenderNotifier.value =
                                              v as String?;
                                        }:(Null) {
                                          return null;
                                        }
                                      ),
                                    )),
                            addVertical(10),
                            titleHeading(StringConstants.dob.t(context)),
                            DateOfBirthComponent(
                                dateofbirthcontroller:
                                    profileViewModel.ProfiledateOfBirthController),
                            addVertical(20),
                            profileViewModel.kyc == 'Not interested'
                                ? InputTextField(
                                    isfilled: true,
                                    readOnly: true,
                                    canRequestFocus: false,
                                    fillcolor: AppColors.app_primary_color,
                                    hintText: StringConstants.joinasJournalist.t(context),
                                    hintstyle: TextStyles.body4(
                                        color: AppColors.white),
                                    contentPadding:
                                        EdgeInsets.symmetric(horizontal: 20),
                                    enableBorderColor:
                                        AppColors.app_primary_color,
                                    onTap: () {
                                     Navigator.pushNamed(context, RouteList.creatingFeedLoginScreen);
                                    },
                                  )
                                : profileViewModel.kyc == 'Approved'
                                    ? InputTextField(
                                        isfilled: true,
                                        readOnly: true,
                                        canRequestFocus: false,
                                        fillcolor: AppColors.app_bgcolor,
                                        hintText: StringConstants.aadhaarVerified.t(context),
                                        hintstyle: TextStyles.body4(
                                            color:
                                                Colors.green.withOpacity(0.8)),
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 20),
                                        suffixIcon: Padding(
                                          padding: const EdgeInsets.all(15),
                                          child: SvgPicture.asset(
                                            ImageConstants.checkcircle,
                                            fit: BoxFit.fill,
                                            height:
                                                getSize(context).height * 0.009,
                                            width:
                                                getSize(context).width * 0.02,
                                          ),
                                        ),
                                        enableBorderColor:
                                            AppColors.app_bgcolor,
                                      )
                                    : SizedBox(),
                            addVertical(20),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 5),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  StringConstants.settings.t(context),
                                  style: TextStyles.body2(),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            addVertical(20),
                            titleHeading(
                              StringConstants.changeLanguage.t(context),
                            ),
                            _listTile(StringConstants.english.t(context), () {
                              profileViewModel.isFormProfile = true;
                              Navigator.pushNamed(
                                  context, RouteList.selectlanguagesScreen);
                            }, Icons.keyboard_arrow_right, context),
                            addVertical(20),
                            _listTile(StringConstants.aboutUs.t(context), () {
                              termsViewModel.aboutusData(context);
                            }, Icons.keyboard_arrow_right, context),
                            addVertical(20),
                            _listTile(StringConstants.fAQ.t(context), () {
                              Navigator.pushNamed(context, RouteList.faqScreen);
                            }, Icons.keyboard_arrow_right, context),
                            addVertical(20),
                            _listTile(StringConstants.contactUs.t(context), () {
                              termsViewModel.contactusData(context);
                            }, Icons.keyboard_arrow_right, context),
                            addVertical(20),
                            _listTile(StringConstants.logOut.t(context), () {
                              profileViewModel.imageFileList.clear();
                              profileViewModel.coverImgList.clear();
                              logoutWidget(context);
                            }, Icons.logout, context),
                            addVertical(20),
                            InkWell(
                              focusColor: Colors.transparent,
                              onTap: () {
                                Navigator.pushNamed(context,
                                    RouteList.accountDeleteSuccessScreen);
                              },
                              child: Align(
                                alignment: Alignment.center,
                                child: Text(
                                  StringConstants.deleteMyAccount.t(context),
                                  style: TextStyles.body1(
                                      color: AppColors.border_color
                                          .withOpacity(0.7)),
                                ),
                              ),
                            ),
                            addVertical(26),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
         ),
    );
  }

  Widget _listTile(
      String title, Function()? onTap, IconData? icon, BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.app_bgcolor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: ListTile(
          onTap: onTap,
          title: Text(
            title,
            style: TextStyles.body2(),
          ),
          contentPadding: EdgeInsets.only(left: 20, right: 10),
          trailing: Icon(
            icon ?? Icons.keyboard_arrow_right,
          )),
    );
  }

  Widget titleHeading(String title) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15),
          child: Text(title,
              textAlign: TextAlign.start,
              style: TextStyles.caption2(fontWeight: FontWeight.w500)),
        ),
        addVertical(10)
      ],
    );
  }
}
