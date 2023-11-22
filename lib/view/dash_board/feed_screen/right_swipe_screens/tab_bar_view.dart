import 'package:flutter/material.dart';

import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/constants/text_styles.dart';
import 'post_user_feeds.dart';
import 'post_user_polls.dart';

class TabBarWidget extends StatelessWidget {
  const TabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        appBar: AppBar(
          toolbarHeight: 10,
          leadingWidth: 0,
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.app_bgcolor,
          bottom: TabBar(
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
            indicatorPadding: EdgeInsets.symmetric(horizontal: 20),
            unselectedLabelColor: AppColors.app_text_color.withOpacity(0.6),
            unselectedLabelStyle: TextStyles.body2(),
          ),
        ),
        body: TabBarView(children: [PostUserFeeds(), PostUserPolls()]),
      ),
    );
  }
}
