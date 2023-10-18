import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/view/dash_board/like/followed_screens.dart';
import 'package:the_bharat_news_app/view/dash_board/like/liked-screens.dart';
import 'package:the_bharat_news_app/view/dash_board/like/polls_screens.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';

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
            bottom:  TabBar(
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
                  text: (StringConstants.Liked),
                  
                ),
                 Tab(
                  text: (StringConstants.Followed),
                ),
                Tab(
                  text: (StringConstants.Polls),
                ),
              ],
            ),
            
            title: Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                StringConstants.AllLiked,
                style: TextStyles.subtitle(),
              ),
            ),
            backgroundColor: AppColors.slidercolor.withOpacity(0.3),
          ),
          body: TabBarView(
            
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
