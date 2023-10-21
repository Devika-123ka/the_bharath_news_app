import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import 'followed_screens.dart';
import 'like_screens.dart';
import 'polls_screens.dart';

class LikeScreen extends StatelessWidget with BaseContextHelpers {
  const LikeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            bottom: TabBar(
              labelPadding: EdgeInsets.all(8),
              indicatorColor: AppColors.app_primary_color,
              labelColor: AppColors.black,
              dividerColor: AppColors.slidercolor.withOpacity(0.3),
              indicatorSize: TabBarIndicatorSize.tab,
              unselectedLabelColor: AppColors.app_text_color,
              unselectedLabelStyle: TextStyles.body1(),
              labelStyle: TextStyles.body1(),
              tabs: [
                Tab(
                  text: (StringConstants.liked.t(context)),
                ),
                Tab(
                  text: (StringConstants.followed.t(context)),
                ),
                Tab(
                  text: (StringConstants.polls.t(context)),
                ),
              ],
            ),
            title: Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                StringConstants.allLiked.t(context),
                style: TextStyles.subtitle(),
              ),
            ),
            backgroundColor: AppColors.slidercolor.withOpacity(0.3),
          ),
          body: //Center(
              //   child: Text('Coming Soon',style: TextStyles.subtitle(fontSize: 32),),
              // ),
              TabBarView(
            children: [
              Column(
                children: [
                  addVertical(20),
                  Expanded(child: LikedFeedScreens()),
                ],
              ),
              Column(
                children: [
                  addVertical(20),
                  Expanded(child: FollowedScreens()),
                ],
              ),
              Column(
                children: [
                  addVertical(20),
                  Expanded(child: PollScreens()),
                ],
              ),
            ],
          ),
          backgroundColor: AppColors.slidercolor.withOpacity(0.3),
        ), // Scaffold
      ), // DefaultTabController
    ); // MaterialApp
  }
}
