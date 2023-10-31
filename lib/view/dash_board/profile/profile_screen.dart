import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import '../../../core/enums.dart';
import '../../../common/constants/constantdata.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/validations/validate_mixin.dart';
import '../../../core/api_constants.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/profile_view_model.dart';
import '../../widget/bottom_navigation_bar_components.dart';
import '../../widget/camera_components.dart';
import '../../widget/drop_down_component.dart';
import '../../widget/logout_dailog.dart';
import '../../widget/text_field.dart';
import '../web_view_screen/web_view_screen.dart';

// ignore: must_be_immutable
class ProfileScreen extends StatelessWidget
    with BaseContextHelpers, ValidationMixins {
  ProfileScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final profileViewModel = Provider.of<ProfileViewModel>(context);
    return Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          automaticallyImplyLeading: false,
          title: Padding(
            padding: const EdgeInsets.all(15),
            child: Text(
              StringConstants.myProfile.t(context),
              style: TextStyles.subtitle(),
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
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        InkWell(
                          onTap: () {
                            profileViewModel.coverImgList.clear();
                            _openBottomSheet(context, true, profileViewModel);
                          },
                          child: Container(
                              margin: EdgeInsets.all(6),
                              width: double.infinity,
                              height: 140,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border:
                                    Border.all(color: AppColors.app_bgcolor),
                                color: AppColors.profilecolor,
                              ),
                              child: profileViewModel.coverImgList.isEmpty
                                  ? Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Align(
                                        alignment: Alignment.topLeft,
                                        child: Text(
                                          'Set background image',
                                          style: TextStyles.caption2(
                                              color: AppColors.app_text_color
                                                  .withOpacity(0.5)),
                                        ),
                                      ),
                                    )
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(16.0),
                                      child: Image.file(
                                        File(profileViewModel
                                            .coverImgList.first.path),
                                        fit: BoxFit.cover,
                                        height: getSize(context).height * 0.30,
                                        width: double.infinity,
                                      ),
                                    )),
                        ),
                        Positioned(
                          bottom: -44,
                          left: 1,
                          right: 1,
                          child: Center(
                            child: CircleAvatar(
                                radius: 50,
                                backgroundColor: AppColors.app_bgcolor,
                                child: profileViewModel.imageFileList.isEmpty
                                    ? InkWell(
                                        onTap: () {
                                          profileViewModel.imageFileList
                                              .clear();
                                          _openBottomSheet(
                                              context, false, profileViewModel);
                                        },
                                        child: profileViewModel.profilePic == ''
                                            ? Image.asset(ImageConstants.camera)
                                            : ClipOval(
                                                child: Image.network(
                                                    profileViewModel
                                                            .profilePic ??
                                                        '',
                                                    width: 100,
                                                    height: 100,
                                                    fit: BoxFit.cover),
                                              ),
                                      )
                                    : InkWell(
                                        onTap: () {
                                         
                                          profileViewModel.imageFileList
                                              .clear();
                                          _openBottomSheet(
                                              context, false, profileViewModel);
                                                
                                        },
                                        child: ClipOval(
                                          child: Image.file(
                                          
                                              File(profileViewModel
                                                  .imageFileList.first.path),
                                              width: 100,
                                              height: 100,
                                              fit: BoxFit.cover),
                                        ),
                                      )),
                          ),
                        ),
                        /* Positioned(
                            right: 16,
                            bottom: 16,
                            child: InkWell(
                                onTap: () {
                                  deleteImage(context);
                                },
                                child: Image.asset(ImageConstants.trashlogo))),*/
                        addVertical(20),
                      ],
                    ),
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
                            controller: profileViewModel.nameController,
                            validator: validateFirstName,
                            isfilled: true,
                            fillcolor: AppColors.app_bgcolor,
                            keyboardType: TextInputType.name,
                            hintText: StringConstants.fullName.t(context),
                            hintstyle: TextStyles.body4(
                                color:
                                    AppColors.app_text_color.withOpacity(0.5)),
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
                            controller: profileViewModel.emailController,
                            validator: validateemail,
                            isfilled: true,
                            fillcolor: AppColors.app_bgcolor,
                            keyboardType: TextInputType.emailAddress,
                            hintText: StringConstants.email.t(context),
                            hintstyle: TextStyles.body4(
                                color:
                                    AppColors.app_text_color.withOpacity(0.5)),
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
                              valueListenable: profileViewModel.genderNotifier,
                              builder: (context, value, child) =>
                                  CustomDropDown(
                                    bgcolor: AppColors.app_bgcolor,
                                    value: value,
                                    items: constantData.gender
                                        .map((e) => DropdownMenuItem<String>(
                                              child: Text(
                                                e,
                                                style: TextStyles.body2(),
                                              ),
                                              value: e,
                                            ))
                                        .toList(),
                                    hintText: "Select Gender",
                                    onChanged: (v) {
                                      profileViewModel.genderNotifier.value =
                                          v as String?;
                                    },
                                  )),
                          addVertical(10),
                          titleHeading(StringConstants.dob.t(context)),
                          InputTextField(
                            controller: profileViewModel.dateOfBirthController,
                            isfilled: true,
                            fillcolor: AppColors.app_bgcolor,
                            keyboardType: TextInputType.phone,
                            hintText: StringConstants.dateOfBirth.t(context),
                            hintstyle: TextStyles.body4(
                                color:
                                    AppColors.app_text_color.withOpacity(0.5)),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 20),
                            suffixIcon: InkWell(
                                onTap: () {
                                  _selectDate(
                                      context,
                                      profileViewModel
                                          .dateOfBirthController.text,
                                      profileViewModel.dateOfBirthController);
                                },
                                child: Icon(Icons.calendar_today_outlined)),
                            enableBorderColor: AppColors.app_bgcolor,
                          ),
                          addVertical(20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                StringConstants.settings.t(context),
                                style: TextStyles.body2(),
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ),
                          /*  addVertical(20),
                          titleHeading(
                            StringConstants.changeLanguage.t(context),
                          ),
                          _listTile(StringConstants.english.t(context), () {
                            // Navigator.pushNamed(
                            //     context, RouteList.selectlanguagesScreen);
                          }, Icons.keyboard_arrow_right),*/
                          addVertical(20),
                          _listTile(StringConstants.aboutUs.t(context), () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => WedViewScreen(
                                          title: StringConstants.aboutUs
                                              .t(context),
                                          uri: ApiConstants.aboutUs,
                                        )));
                          }, Icons.keyboard_arrow_right, context),
                          addVertical(20),
                          _listTile(StringConstants.fAQ.t(context), () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => WedViewScreen(
                                          title: StringConstants.fAQ.t(context),
                                          uri: ApiConstants.fAQ,
                                        )));
                          }, Icons.keyboard_arrow_right, context),
                          addVertical(20),
                          _listTile('Contact Us', () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => WedViewScreen(
                                          title: 'Contact Us',
                                          uri: ApiConstants.contactUs,
                                        )));
                          }, Icons.keyboard_arrow_right, context),
                          addVertical(20),
                          _listTile("Log Out", () {
                            profileViewModel.imageFileList.clear();
                            profileViewModel.coverImgList.clear();
                            logoutWidget(context);
                          }, Icons.logout, context),
                          addVertical(20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationButton(
          text: StringConstants.submit.t(context),
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              profileViewModel.imageFileList.isEmpty
                  ? profileViewModel.coverImgList.isEmpty
                      ? profileViewModel.profileUpdate(context)
                      : profileViewModel.coverImg(context)
                  : profileViewModel.uploadProfilePic(context);
            }
          },
        ));
  }

  Future<void> _openBottomSheet(
      BuildContext context, bool isCoverImg, ProfileViewModel viewmodel) {
    return openBottomSheet(context,
        child: CameraBottomSheetDesign(
          cameraOnTap: () {
            Navigator.pop(context);
            viewmodel.selectImages(isCoverImg, source: SelectSource.camera);
          },
          galleryOnTap: () {
            Navigator.pop(context);
            viewmodel.selectImages(isCoverImg, source: SelectSource.gallery);
          },
        ));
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

  Future<void> _selectDate(BuildContext context, String initialDate,
      TextEditingController controller) async {
    DateTime currentDate = DateTime.now();
    DateTime maximumDate = DateTime(currentDate.year - 100);
    DateTime minimumDate = DateTime(currentDate.year - 13);
    if (initialDate.isNotEmpty) {
      final initial = DateTime.parse(initialDate);
      if (minimumDate.isAfter(initial)) {
        minimumDate = initial;
      }
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: minimumDate,
      firstDate: maximumDate,
      lastDate: minimumDate,
    );

    if (picked != null) {
      final formattedDate = DateFormat("dd-MM-yyyy").format(picked);
      controller.text = formattedDate;
    }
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
