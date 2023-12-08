import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view_model/kyc_detail_update_viewmodel.dart';
import '../../common/constants/route_constant.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../view_model/create_feed_viewmodel.dart';
import '../widget/button.dart';
import '../widget/text_field.dart';

class SelectNewsPreference extends StatelessWidget with BaseContextHelpers {
   SelectNewsPreference({super.key});
   final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final addingPreferenceViewModel = Provider.of<CreateFeedViewModel>(context);
    final kycDetailsUpdate=Provider.of<KycDetailsUpdate>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.white,
      title: Text(
        StringConstants.changeNewsPreference.t(context),
        style: TextStyles.subtitle(),
      ),),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              addVertical(10),
              titleHeading(
                StringConstants.selectState.t(context),
              ),
              addVertical(8),
              dropdown(
                validator: (value) {
                                  if (value!.isEmpty) {
                                  return StringConstants.pleaseSelectState.t(context);                                     
                                  } 
                                  return null;
                                },
                  controller: addingPreferenceViewModel.statePerferenceValues,
                  context,
                  hinttext: StringConstants.selectState.t(context), onTap: () {
                Navigator.pushNamed(context, RouteList.selectStatePreference);
              }),
              addVertical(10),
              titleHeading(
                StringConstants.selectDistricts.t(context),
              ),
              addVertical(8),
              dropdown(
                  controller: addingPreferenceViewModel.districtPerferenceValues,
                  validator:(value) {
                                  if (value!.isEmpty) {
                                    return StringConstants.pleaseSelectDistrict.t(context);
                                        
                                  } 
                                  return null;
                                },
                  context,
                  hinttext: StringConstants.selectDistricts.t(context),
                  onTap: () {
                addingPreferenceViewModel.filterPerferncesDistricts();
                Navigator.pushNamed(context, RouteList.selectDistricts);
              }),
              addVertical(10),
              titleHeading(
                StringConstants.selectCategory.t(context),
              ),
              addVertical(8),
              dropdown(
                  controller: addingPreferenceViewModel.categoryPerferenceValues,
                  validator:(value) {
                                  if (value!.isEmpty) {
                                    return StringConstants.pleaseSelectCategory.t(context);
                                       
                                  } 
                                  return null;
                                },
                  context,
                  hinttext: StringConstants.selectCategory.t(context), onTap: () {
                Navigator.pushNamed(context, RouteList.selectCategory);
              }),
              Spacer(),
              Center(
                child: Button(
                  width: getSize(context).width * 0.6,
                  buttonHeight: getSize(context).height * 0.06,
                  text:addingPreferenceViewModel.isChangePreference
                      ? StringConstants.apply.t(context)
                      : StringConstants.getStarted.t(context),
                  onPressed: () {
                    if (_formKey.currentState!.validate())
                    {
                      addingPreferenceViewModel.addPreferences(context);
                      }
                  },
                ),
              ),
              addVertical(24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    StringConstants.formore.t(context),
                    style: TextStyles.body2(color: AppColors.app_primary_color),
                  ),
                  addHorizontal(5),
                  SvgPicture.asset(ImageConstants.info),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget dropdown(BuildContext context,
      {required hinttext, required Function() onTap, required controller,String? Function(String?)?validator}) {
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

Widget titleHeading(String title) {
  return Padding(
    padding: const EdgeInsets.only(left: 8),
    child: Text(
      title,
      style: TextStyles.body2(),
    ),
  );
}
