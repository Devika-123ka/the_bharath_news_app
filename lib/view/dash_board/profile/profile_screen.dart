import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/route_constant.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/validations/validate_mixin.dart';
import '../../../core/api_mixin.dart';
import '../../../data/local_storage.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../../widget/bottom_navigation_bar_components.dart';
import '../../widget/drop_down_component.dart';
import '../../widget/text_field.dart';

// ignore: must_be_immutable
class ProfileScreen extends StatelessWidget
    with BaseContextHelpers, ValidationMixins {
  ProfileScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final dashBoardviewModel = Provider.of<DashBoardViewModel>(context);
    return Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            StringConstants.myProfile.t(context),
            style: TextStyles.subtitle(),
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
                        Container(
                          margin: EdgeInsets.all(6),
                          width: double.infinity,
                          height: 140,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.app_bgcolor),
                            color: AppColors.profilecolor,
                          ),
                        ),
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
                        Positioned(
                            left: MediaQuery.of(context).size.width * 0.07,
                            top: MediaQuery.of(context).size.width * 0.06,
                            child: Text(
                              StringConstants.setBackGround.t(context),
                              style: TextStyles.caption2(
                                  color: AppColors.app_text_color
                                      .withOpacity(0.5)),
                            )),
                        Positioned(
                            left: MediaQuery.of(context).size.width * 0.8,
                            bottom: MediaQuery.of(context).size.width * 0.05,
                            child:
                                Image.asset(ImageConstants.profilegallerylogo)),
                        addVertical(20),
                      ],
                    ),
                    addVertical(60),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          titleHeading(StringConstants.fullName.t(context),),
                          addVertical(10),
                          InputTextField(
                            controller: nameController,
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
                            hintText: StringConstants.enterPhoneNumber.t(context),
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
                            controller: emailController,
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
                              ].map<DropdownMenuItem<String>>(
                                  (String category) {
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
                                  color: AppColors.app_text_color,
                                  fontSize: 14)),
                          addVertical(10),
                          titleHeading(StringConstants.dob.t(context)),
                          addVertical(20),
                          InputTextField(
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
                            suffixIcon: Icon(Icons.calendar_today_outlined),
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
                            Navigator.pushNamed(
                                context, RouteList.selectlanguagesScreen);
                          }, Icons.keyboard_arrow_right),
                          addVertical(20),
                          _listTile(StringConstants.aboutUs.t(context), () {},
                              Icons.keyboard_arrow_right),
                          // addVertical(20),
                          // _listTile(StringConstants.fAQ.t(context), () {},
                          //     Icons.keyboard_arrow_right),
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

  Widget titleHeading(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 15),
      child: Text(title,
          textAlign: TextAlign.start,
          style: TextStyles.caption2(fontWeight: FontWeight.w500)),
    );
  }
  
}
