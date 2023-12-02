import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import 'followed_screens.dart';
import 'like_screens.dart';
import 'polls_screens.dart';

class LikeTabScreen extends StatelessWidget with BaseContextHelpers {
  const LikeTabScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return WillPopScope(
      onWillPop: () => dashBoardViewModel.screensBackAction(),
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            toolbarHeight: 40,
            automaticallyImplyLeading: false,
            title: Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                StringConstants.allLiked.t(context),
                style: TextStyles.subtitle(),
              ),
            ),
            elevation: 0,
            bottom: TabBar(
              indicatorColor: AppColors.app_primary_color,
              labelColor: AppColors.black,
              dividerColor: AppColors.app_bgcolor,
              indicatorSize: TabBarIndicatorSize.tab,
              unselectedLabelColor: AppColors.app_text_color.withOpacity(0.6),
              unselectedLabelStyle: TextStyles.body2(),
              labelStyle: TextStyles.body3(),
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
              LikedFeedScreens(),
              FollowedScreens(),
              PollScreens(),
            ],
          ),
          backgroundColor: AppColors.app_bgcolor,
        ),
      ),
    );
  }
}
