import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view_model/image_picker_viewmodel.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/route_constant.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/validations/validate_mixin.dart';
import '../../../core/api_constants.dart';
import '../../../core/api_mixin.dart';
import '../../../data/local_storage.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../../../view_model/dropdown_view_model.dart';
import '../../../view_model/profile_view_model.dart';
import '../../widget/bottom_navigation_bar_components.dart';
import '../../widget/drop_down_component.dart';
import '../../widget/text_field.dart';
import '../web_view_screen/web_view_screen.dart';

// ignore: must_be_immutable
class ProfileScreen extends StatelessWidget
    with BaseContextHelpers, ValidationMixins {
  ProfileScreen({super.key});
  Future<void> _pickedImage(BuildContext context, ImageSource source) async {
    final imagePickerr = ImagePicker();
    final XFile? image = await imagePickerr.pickImage(source: source);

    if (image != null) {
      Provider.of<ImageprofileSelector>(context, listen: false).setImage(image);
      Navigator.of(context).pop();
    }
  }

  Future<void> _pickdpImage(BuildContext context, ImageSource source) async {
    final imagePicked = ImagePicker();
    final XFile? image = await imagePicked.pickImage(source: source);

    if (image != null) {
      Provider.of<ImagedpSelector>(context, listen: false).setImage(image);
      Navigator.of(context).pop();
    }
  }

  Future<void> _deleteImage(BuildContext context) async {
    final imageSelectedModel =
        Provider.of<ImageprofileSelector>(context, listen: false);

    if (imageSelectedModel.image != null) {
      return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Confirm Delete"),
            content:
                Text("Are you sure you want to delete the selected image?"),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  imageSelectedModel.deleteImage();
                  Navigator.of(context).pop();
                },
                child: Text("Delete"),
              ),
            ],
          );
        },
      );
    }
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final dashBoardviewModel = Provider.of<DashBoardViewModel>(context);
    final dropdownviewModel = Provider.of<DropDownViewModel>(context);
    final profileViewModel = Provider.of<ProfileViewModel>(context);
    return Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Padding(
            padding: const EdgeInsets.all(15),
            child: Text(
              StringConstants.myProfile.t(context),
              style: TextStyles.subtitle(),
            ),
          ),
        ),
        body: // Center(
            //   child: Text('Coming Soon',style: TextStyles.subtitle(fontSize: 32),),
            // ),
            Form(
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
                            final imageSelectorModel =
                                Provider.of<ImageprofileSelector>(context,
                                    listen: false);

                            if (imageSelectorModel.image == null) {
                              showModalBottomSheet(
                                context: context,
                                builder: (context) {
                                  return Container(
                                    height: getSize(context).height * 0.3,
                                    color: AppColors.white,
                                    child: Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(20),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Please select an option from below to get the image',
                                              style: TextStyles.subtitle(),
                                              textAlign: TextAlign.center,
                                            ),
                                            addVertical(20),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                IconButton(
                                                    onPressed: () {
                                                      _pickedImage(context,
                                                          ImageSource.camera);
                                                    },
                                                    icon: CircleAvatar(
                                                        child: Icon(Icons
                                                            .photo_camera))),
                                                addHorizontal(50),
                                                IconButton(
                                                    onPressed: () {
                                                      _pickedImage(context,
                                                          ImageSource.gallery);
                                                    },
                                                    icon: CircleAvatar(
                                                        foregroundColor:
                                                            AppColors.white,
                                                        child: Image.asset(
                                                          ImageConstants
                                                              .gallerylogo,
                                                          width: 20,
                                                          height: 20,
                                                        )))
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'Camera',
                                                  style: TextStyles.body1(),
                                                ),
                                                addHorizontal(50),
                                                Text(
                                                  'Gallery',
                                                  style: TextStyles.body1(),
                                                )
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            }
                          },
                          child: Container(
                            margin: EdgeInsets.all(6),
                            width: double.infinity,
                            height: 140,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.app_bgcolor),
                              color: AppColors.profilecolor,
                            ),
                            child: Consumer<ImageprofileSelector>(
                                builder: (context, imageSelectedModel, child) {
                              final selectedImage = imageSelectedModel.image;
                              if (selectedImage != null) {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(16.0),
                                  child: Image.file(
                                    File(selectedImage.path),
                                    fit: BoxFit.cover,
                                    height: getSize(context).height * 0.30,
                                    width: double.infinity,
                                  ),
                                );
                              } else {
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      'Set background image',
                                      style: TextStyles.caption2(
                                          color: AppColors.app_text_color
                                              .withOpacity(0.5)),
                                    ),
                                  ),
                                );
                              }
                            }),
                          ),
                        ),
                        Positioned(
                          bottom: -44,
                          left: 124,
                          child: Center(
                            child: CircleAvatar(
                              radius: 50,
                              backgroundColor: AppColors.app_bgcolor,
                              child: InkWell(onTap: () {
                                final imagedpSelectorModel =
                                    Provider.of<ImagedpSelector>(context,
                                        listen: false);

                                if (imagedpSelectorModel.image == null) {
                                  showModalBottomSheet(
                                    context: context,
                                    builder: (context) {
                                      return Container(
                                        height: getSize(context).height * 0.3,
                                        color: AppColors.white,
                                        child: Center(
                                          child: Padding(
                                            padding: const EdgeInsets.all(20),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'Please select an option from below to get the image',
                                                  style: TextStyles.subtitle(),
                                                  textAlign: TextAlign.center,
                                                ),
                                                addVertical(20),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    IconButton(
                                                        onPressed: () {
                                                          _pickdpImage(
                                                              context,
                                                              ImageSource
                                                                  .camera);
                                                        },
                                                        icon: CircleAvatar(
                                                            child: Icon(Icons
                                                                .photo_camera))),
                                                    addHorizontal(50),
                                                    IconButton(
                                                        onPressed: () {
                                                          _pickdpImage(
                                                              context,
                                                              ImageSource
                                                                  .gallery);
                                                        },
                                                        icon: CircleAvatar(
                                                            foregroundColor:
                                                                AppColors.white,
                                                            child: Image.asset(
                                                              ImageConstants
                                                                  .gallerylogo,
                                                              width: 20,
                                                              height: 20,
                                                            )))
                                                  ],
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Camera',
                                                      style: TextStyles.body1(),
                                                    ),
                                                    addHorizontal(50),
                                                    Text(
                                                      'Gallery',
                                                      style: TextStyles.body1(),
                                                    )
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                }
                              }, child: Consumer<ImagedpSelector>(builder:
                                  (context, imagedpSelectedModel, child) {
                                final selectedImage =
                                    imagedpSelectedModel.image;
                                if (selectedImage != null) {
                                  return ClipOval(
                                    child: Image.file(
                                      File(selectedImage.path),
                                      width: 100,
                                      height: 100,
                                      fit: BoxFit.cover,
                                    ),
                                  );
                                } else {
                                  return Image.asset(ImageConstants.camera);
                                }
                              })),
                            ),
                          ),
                        ),
                        Positioned(
                            left: MediaQuery.of(context).size.width * 0.8,
                            bottom: MediaQuery.of(context).size.width * 0.05,
                            child: InkWell(
                                onTap: () {
                                  _deleteImage(context);
                                },
                                child: Image.asset(ImageConstants.trashlogo))),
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
                          addVertical(10),
                          InputTextField(
                            controller: profileViewModel.nameController,
                            validator: validateFirstName,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(30),
                            ],
                            isfilled: true,
                            fillcolor: AppColors.app_bgcolor,
                            keyboardType: TextInputType.name,
                            hintText: StringConstants.fullName.t(context),
                            hintstyle: TextStyles.body2(
                                color: AppColors.sub_title_color),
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
                          addVertical(10),
                          InputTextField(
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
                          addVertical(10),
                          InputTextField(
                            controller: profileViewModel.emailController,
                            validator: validateemail,
                            isfilled: true,
                            fillcolor: AppColors.app_bgcolor,
                            keyboardType: TextInputType.emailAddress,
                            hintText: StringConstants.email.t(context),
                            hintstyle: TextStyles.body2(
                                color: AppColors.sub_title_color),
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
                          addVertical(20),
                          ValueListenableBuilder(
                              valueListenable:
                                  dropdownviewModel.gendervalueNotifier,
                              builder: (context, value, child) =>
                                  CustomDropDown(
                                    bgcolor: AppColors.app_bgcolor,
                                    value: value,
                                    items: dropdownviewModel.gender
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
                                      dropdownviewModel.gendervalueNotifier
                                          .value = v as String?;
                                    },
                                  )),
                          addVertical(10),
                          titleHeading(StringConstants.gender.t(context)),
                          addVertical(10),
                          CustomDropDown(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: AppColors.app_bgcolor),
                            items: <String>[
                              'MALE',
                              'FEMALE',
                              'OTHER',
                            ].map<DropdownMenuItem<String>>((String category) {
                              return DropdownMenuItem<String>(
                                value: category,
                                child: Text(
                                  category,
                                  style: TextStyle(fontSize: 14),
                                ),
                              );
                            }).toList(),
                            hintText: StringConstants.selectGender.t(context),
                            hintstyle: TextStyles.body2(
                                color: AppColors.app_text_color, fontSize: 14),
                            onChanged: (v) {
                              dropdownviewModel.gendervalueNotifier.value =
                                  v as String?;
                            },
                          ),
                          addVertical(10),
                          titleHeading(StringConstants.dob.t(context)),
                          addVertical(20),
                          InputTextField(
                            controller: profileViewModel.dateOfBirthController,
                            isfilled: true,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(10),
                              FilteringTextInputFormatter.singleLineFormatter
                            ],
                            fillcolor: AppColors.app_bgcolor,
                            keyboardType: TextInputType.phone,
                            hintText: StringConstants.dateOfBirth.t(context),
                            hintstyle: TextStyles.body2(
                                color: AppColors.sub_title_color),
                            contentPadding: EdgeInsets.only(left: 20),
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
                          addVertical(20),
                          titleHeading(
                            StringConstants.changeLanguage.t(context),
                          ),
                          addVertical(10),
                          _listTile(StringConstants.english.t(context), () {
                            // Navigator.pushNamed(
                            //     context, RouteList.selectlanguagesScreen);
                          }, Icons.keyboard_arrow_right),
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
                          }, Icons.keyboard_arrow_right),
                          addVertical(20),
                          _listTile(StringConstants.fAQ.t(context), () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => WedViewScreen(
                                          title: StringConstants.fAQ.t(context),
                                          uri: ApiConstants.fAQ,
                                        )));
                          }, Icons.keyboard_arrow_right),
                          addVertical(20),
                          _listTile('Contact Us', () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => WedViewScreen(
                                          title: 'Contact Us',
                                          uri: ApiConstants.contactUs,
                                        )));
                          }, Icons.keyboard_arrow_right),
                          addVertical(20),
                          _listTile("Log Out", () {
                            showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: Text(
                                        'Are your sure you want to logout?'),
                                    actions: [
                                      TextButton(
                                          onPressed: () async {
                                            await LocalStorage.setAuthenticate(
                                                false);
                                            Navigator.pushNamedAndRemoveUntil(
                                                context,
                                                RouteList.loginScreen,
                                                (route) => false);
                                            dashBoardviewModel.screenIndex = 2;
                                          },
                                          child: Text('OK')),
                                      TextButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: Text('Cancel'))
                                    ],
                                  );
                                });
                          }, Icons.logout),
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
              profileViewModel.postProfileData();
              //   context.go(RouteList.homeScreen);
            }
          },
        ));
  }

  Widget _listTile(
    String title,
    Function()? onTap,
    IconData? icon,
  ) {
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
          trailing: Icon(
            icon ?? Icons.keyboard_arrow_right,
          )
          // trailing: Icon(
          //   Icons.keyboard_arrow_right,
          //   color: AppColors.app_text_color,
          // ),
          ),
    );
  }

  Future<void> _selectDate(BuildContext context, String initialDate,
      TextEditingController controller) async {
    DateTime currentDate = DateTime.now();
    if (initialDate.isNotEmpty) {
      final initial = DateTime.parse(initialDate);
      if (currentDate.isAfter(initial)) {
        currentDate = initial;
      }
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: currentDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      final formattedDate = DateFormat("dd-MM-yyyy").format(picked);
      controller.text = formattedDate;
    }
  }

  Widget titleHeading(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 15),
      child: Text(title,
          textAlign: TextAlign.start,
          style: TextStyles.caption2(fontWeight: FontWeight.w500)),
    );
  }
}
