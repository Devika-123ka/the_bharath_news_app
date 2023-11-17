import 'package:flutter/material.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../core/api_mixin.dart';
import 'feed_and_polls_screen.dart';

class FeedCreatingScreen extends StatelessWidget with BaseContextHelpers {
  const FeedCreatingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              StringConstants.allFeeds.t(context),
              style: TextStyles.subtitle(),
            ),
          ),
        
        backgroundColor: AppColors.white,
        automaticallyImplyLeading: false,
      ),
      body: FeedAndPollCreateScreen(),
      floatingActionButton: SizedBox(
        width: getSize(context).width * 0.3,
        height: getSize(context).height * 0.06,
        child: FloatingActionButton.extended(
          onPressed: () {
         // Navigator.pushNamed(context, RouteList.feedStepOne);
         // Navigator.pushNamed(context, RouteList.faqScreen);
        // Navigator.pushNamed(context, RouteList.selectState);
         //Navigator.pushNamed(context, RouteList.selectStatePreference);
         Navigator.pushNamed(context, RouteList.selectNewsPreference);
          },
          icon: Icon(
            Icons.edit_outlined,
            color: AppColors.white,
          ),
          label: Text(
            StringConstants.create.t(context),
            style: TextStyles.body1(color: AppColors.white),
          ),
          backgroundColor: AppColors.app_primary_color,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
      ),
    )
    );
  }
}
