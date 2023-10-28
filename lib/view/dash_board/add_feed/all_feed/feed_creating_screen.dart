import 'package:flutter/material.dart';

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
            padding: const EdgeInsets.all(30),
            child: Text(
              "All Feeds",
              style: TextStyles.subtitle(),
            ),
          ),
          //leading: InkWell(
           //   onTap: () {
            ////    Navigator.pushNamed(context, RouteList.kycScreen);
            //  },
             // child: Icon(Icons.arrow_back)),
          backgroundColor: AppColors.white,
          automaticallyImplyLeading: false,
        ),
        body: FeedAndPollCreateScreen(),
        floatingActionButton: SizedBox(
          width: getSize(context).width * 0.3,
          height: getSize(context).height * 0.06,
          child: FloatingActionButton.extended(
            onPressed: () {
              Navigator.pushNamed(context, RouteList.feedStepOne);
            },
            icon: Icon(
              Icons.edit_outlined,
              color: AppColors.app_secondary_color.withOpacity(0.6),
            ),
            label: Text(
              'Create',
              style: TextStyles.body1(
                  color: AppColors.app_secondary_color.withOpacity(0.6)),
            ),
            backgroundColor: AppColors.app_primary_color,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
        ),
      ),
    );
  }
}
