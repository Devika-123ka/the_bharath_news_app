import 'package:flutter/material.dart';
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
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.createFeedOrPoll.t(context),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            addVertical(10),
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
              items: <String>[
                StringConstants.telangana.t(context),
                StringConstants.andhraPradesh.t(context),
              ].map<DropdownMenuItem<String>>((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(
                    category,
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
              items: <String>[
                StringConstants.hyderabad.t(context),
                StringConstants.vijayawada.t(context),
              ].map<DropdownMenuItem<String>>((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(
                    category,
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
}
