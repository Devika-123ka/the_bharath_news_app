import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../view_model/create_feed_viewmodel.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../core/api_mixin.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/bottom_navigation_bar_components.dart';
import '../../../widget/drop_down_component.dart';

// ignore: must_be_immutable
class FeedStepOne extends StatelessWidget with BaseContextHelpers {
  FeedStepOne({super.key});
  @override
  Widget build(BuildContext context) {
    final addStatesViewmodel = Provider.of<CreateFeedViewModel>(context);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.createFeedOrPoll.t(context),
        onTap: () {
          Navigator.pushNamed(context, RouteList.feedCreatingScreen);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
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
                    'Step 1'),
                stepper(
                    AppColors.border_color.withOpacity(0.3),
                    AppColors.circular_avatar_color,
                    AppColors.border_color.withOpacity(0.3),
                    '2',
                    AppColors.circular_avatar_color,
                    'Step 2'),
                stepper(
                    AppColors.border_color.withOpacity(0.3),
                    AppColors.circular_avatar_color,
                    AppColors.border_color.withOpacity(0.3),
                    '3',
                    AppColors.circular_avatar_color,
                    'Step 3'),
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
            CustomDropDown(
              items: <String>[
                StringConstants.newFeed.t(context),
                StringConstants.poll.t(context),
              ].map<DropdownMenuItem<String>>((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(
                    category,
                    style: TextStyle(fontSize: 14),
                  ),
                );
              }).toList(),
              hintText: StringConstants.newFeedorpol.t(context),
              hintstyle: TextStyles.body2(
                  color: AppColors.app_text_color.withOpacity(0.5)),
            ),
            addVertical(10),
            titleHeading(
              StringConstants.selectStage.t(context),
            ),
            addVertical(8),
            CustomDropDown(
              items: addStatesViewmodel.statesData
                  .map<DropdownMenuItem<String>>((e) {
                return DropdownMenuItem<String>(
                  value: e.state,
                  child: Text(
                    e.state??"",
                    style: TextStyle(fontSize: 14),
                  ),
                );
              }).toList(),
              hintText: StringConstants.telanganaOrAndhraPradesh.t(context),
              hintstyle: TextStyles.body2(
                  color: AppColors.app_text_color.withOpacity(0.5)),
            ),
            addVertical(10),
            titleHeading(StringConstants.selectDistricts.t(context)),
            addVertical(8),
            CustomDropDown(
              items: addStatesViewmodel.districtdata
                  .map<DropdownMenuItem<String>>((e) {
                return DropdownMenuItem<String>(
                  value: e,
                  child: Text(
                    e,
                    style: TextStyle(fontSize: 14),
                  ),
                );
              }).toList(),
              hintText: StringConstants.hyderabad.t(context),
              hintstyle: TextStyles.body2(
                  color: AppColors.app_text_color.withOpacity(0.5)),
            ),
            addVertical(10),
            titleHeading(
              StringConstants.selectCategory.t(context),
            ),
            addVertical(8),
            CustomDropDown(
              items: <String>[
                StringConstants.politics.t(context),
                StringConstants.sports.t(context),
                StringConstants.film.t(context),
                StringConstants.technology.t(context),
                StringConstants.health.t(context),
              ].map<DropdownMenuItem<String>>((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(
                    category,
                    style: TextStyle(fontSize: 14),
                  ),
                );
              }).toList(),
              hintText: StringConstants.politicsSports.t(context),
              hintstyle: TextStyles.body2(
                  color: AppColors.app_text_color.withOpacity(0.5)),
            ),
            Spacer(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationButton(
        text: StringConstants.next.t(context),
        onPressed: () {
          Navigator.pushNamed(context, RouteList.feedStepTwo);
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
}
