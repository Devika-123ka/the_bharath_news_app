import 'package:flutter/material.dart';
import '../../../common/extenstions/string_extenstions.dart';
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
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 0.1,
          automaticallyImplyLeading: false,
          elevation: 0,
          bottom: TabBar(
           // labelPadding: EdgeInsets.all(8),
            indicatorColor: AppColors.app_primary_color,
            labelColor: AppColors.black,
            dividerColor: AppColors.app_bgcolor,
            indicatorSize: TabBarIndicatorSize.tab,
            unselectedLabelColor:
                      AppColors.app_text_color.withOpacity(0.6),
                  unselectedLabelStyle: TextStyles.body2(),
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
          backgroundColor: AppColors.app_bgcolor,
        ),
        body: TabBarView(
          children: [
            Column(
              children: [
               // addVertical(20),
                Expanded(child: LikedFeedScreens()),
              ],
            ),
            Column(
              children: [
               // addVertical(20),
                Expanded(child: FollowedScreens()),
              ],
            ),
            Column(
              children: [
                //addVertical(20),
                Expanded(child: PollScreens()),
              ],
            ),
          ],
        ),
        backgroundColor: AppColors.app_bgcolor,
      ),
    );
  }
}
