import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../common/constants/constantdata.dart';
import '../../../../view_model/create_feed_viewmodel.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../core/api_mixin.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/bottom_navigation_bar_components.dart';
import '../../../widget/drop_down_component.dart';
import '../../../widget/text_field.dart';

// ignore: must_be_immutable
class FeedStepOne extends StatelessWidget with BaseContextHelpers {
  FeedStepOne({super.key});
    final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final addStatesViewmodel = Provider.of<CreateFeedViewModel>(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.createFeedOrPoll.t(context),
        onTap: () {
          Navigator.pushNamed(context, RouteList.homeScreen);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              addVertical(10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  stepper(
                      AppColors.white,
                      AppColors.app_primary_color,
                      AppColors.app_primary_color,
                      '1',
                      AppColors.app_primary_color,
                      StringConstants.stepOne.t(context)),
                  stepper(
                      AppColors.border_color.withOpacity(0.3),
                      AppColors.circular_avatar_color,
                      AppColors.border_color.withOpacity(0.3),
                      '2',
                      AppColors.circular_avatar_color,
                      StringConstants.stepTwo.t(context)),
                  stepper(
                      AppColors.border_color.withOpacity(0.3),
                      AppColors.circular_avatar_color,
                      AppColors.border_color.withOpacity(0.3),
                      '3',
                      AppColors.circular_avatar_color,
                      StringConstants.stepThree.t(context)),
                ],
              ),
              addVertical(15),
              LinearProgressIndicator(
                minHeight: getSize(context).height * 0.003,
                borderRadius: BorderRadius.circular(100),
                backgroundColor: AppColors.profilecolor,
                value: 0.3,
                valueColor:
                    AlwaysStoppedAnimation<Color>(AppColors.app_primary_color),
              ),
              addVertical(20),
              titleHeading(
                StringConstants.selectFeedType.t(context),
              ),
              addVertical(8),
              ValueListenableBuilder(
                  valueListenable: addStatesViewmodel.feedTypeNotifier,
                  builder: (context, value, child) => CustomDropDown(
                        value: value,
                        items: constantData.newfeed
                            .map((e) => DropdownMenuItem<String>(
                                  child: Text(e),
                                  value: e,
                                ))
                            .toList(),
                        hintText: StringConstants.selectFeedType.t(context),
                        onChanged: (v) {
                          addStatesViewmodel.feedTypeNotifier.value =
                              v as String?;
                        },
                      )),
              addVertical(10),
              titleHeading(StringConstants.selectState.t(context)),
              addVertical(8),
              dropdown(
                  controller:addStatesViewmodel.selectedStateValues,
                  validator:(value) {
                                if (value!.isEmpty) {
                                  return StringConstants.pleaseSelectState.t(context);
                                      
                                } 
                                return null;
                              },
                  context,
                  hinttext: StringConstants.selectState.t(context), onTap: () {
               // addStatesViewmodel.getAllPreferencesdata();
                Navigator.pushNamed(context, RouteList.stateSelection);
                
              }),
              addVertical(10),
              titleHeading(StringConstants.selectDistricts.t(context)),
              addVertical(8),
               dropdown(
                  controller:addStatesViewmodel.selectedDistrictValues,
                  validator:(value) {
                                if (value!.isEmpty) {
                                  return StringConstants.pleaseSelectDistrict.t(context);
                                      
                                } 
                                return null;
                              },
                  context,
                  hinttext: StringConstants.selectDistricts.t(context),
                  onTap: () {
                    addStatesViewmodel.filterDistricts();
                Navigator.pushNamed(context, RouteList.districtSelection);
              }),
              addVertical(10),
              titleHeading(
                StringConstants.selectCategory.t(context),),
              addVertical(8),
               dropdown(
                  controller:addStatesViewmodel.selecyedCategoryValues,
                  validator:(value) {
                                if (value!.isEmpty) {
                                  return StringConstants.pleaseSelectCategory.t(context);
                                     
                                } 
                                return null;
                              },
                  context,
                  hinttext: StringConstants.selectCategory.t(context), onTap: () {
                Navigator.pushNamed(context, RouteList.categorySelection);
              }),
              Spacer(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationButton(
        text: StringConstants.next.t(context),
        onPressed: () {
          if (addStatesViewmodel.validationDropDown(context)&&_formKey.currentState!.validate()) {
            Navigator.pushNamed(context, RouteList.feedStepTwo);
          }
        },
      ),
    );
  }

  Widget titleHeading(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(title, style: TextStyles.body2()),
    );
  }

  Widget stepper(
      Color insidebackgroundcolor,
      Color numbercolor,
      Color bordercolor,
      String stepnumber,
      Color textcolor,
      String stepnumbertext) {
    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: bordercolor,
          child: CircleAvatar(
            radius: 12,
            backgroundColor: insidebackgroundcolor,
            child: Text(
              stepnumber,
              style: TextStyles.body4(
                  fontWeight: FontWeight.w500, color: numbercolor),
            ),
          ),
        ),
        addHorizontal(10),
        Text(
          stepnumbertext,
          style: TextStyles.caption2(
              fontWeight: FontWeight.w500, color: textcolor),
        )
      ],
    );
  }
   Widget dropdown(BuildContext context,
      {required hinttext, required Function() onTap, required controller,String? Function(String?)? validator}) {
    return InputTextField(
      validator: validator,
      controller: controller,
      isfilled: true,
      readOnly: true,
      fillcolor: AppColors.white,
      hintText: hinttext,
      hintstyle:
          TextStyles.body4(color: AppColors.app_text_color.withOpacity(0.5)),
      contentPadding: EdgeInsets.symmetric(horizontal: 20),
      onTap: onTap,
      suffixIcon: Icon(Icons.keyboard_arrow_right),
      enableBorderColor: AppColors.white,
    );
  }
}

