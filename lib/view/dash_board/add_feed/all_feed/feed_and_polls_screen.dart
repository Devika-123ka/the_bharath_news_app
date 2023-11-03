import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';

import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../core/api_mixin.dart';
import 'created_feed_screen.dart';
import 'poll_creating_screen.dart';

class FeedAndPollCreateScreen extends StatelessWidget with BaseContextHelpers {
  const FeedAndPollCreateScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.app_bgcolor,
          flexibleSpace: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                TabBar(
                  labelColor: AppColors.app_text_color,
                  labelStyle: TextStyles.body3(),
                  tabs: [
                    Tab(
                      text: StringConstants.createdNews.t(context),
                    ),
                    Tab(
                      text: StringConstants.createdPolls.t(context),
                    ),
                  ],
                  dividerColor: AppColors.app_bgcolor,
                  indicatorColor: AppColors.app_primary_color,
                  indicatorSize: TabBarIndicatorSize.tab,
                  unselectedLabelColor:
                      AppColors.app_text_color.withOpacity(0.6),
                  unselectedLabelStyle: TextStyles.body2(),
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(children: [CreatedFeed(), CreatedPoll()]),
      ),
    );
  }
}
