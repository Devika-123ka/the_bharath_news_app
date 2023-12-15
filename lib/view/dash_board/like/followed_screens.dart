import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/route_constant.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../../../view_model/likes_view_model.dart';
import '../notifications/notificationcardcomponents.dart';
import '../../../core/api_mixin.dart';

class FollowedScreens extends StatelessWidget with BaseContextHelpers {
  FollowedScreens({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final followedViewModel = Provider.of<LikesViewModel>(context);
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return RefreshIndicator(
      color: AppColors.app_primary_color,
      onRefresh: () {
        return followedViewModel.getMyFollowers();
      },
      child: followedViewModel.followedList.isEmpty
          ? Center(
              child: Text(StringConstants.noFollowers.t(context)),
            )
          : ListView.builder(
              itemCount: followedViewModel.followedList.length,
              itemBuilder: ((context, index) {
                final obj = followedViewModel.followedList[index];
                return obj.newsPost?.feedType == 'Feed'
                    ? InkWell(
                        onTap: () {
                          dashBoardViewModel.isSearch = true;
                          followedViewModel.SelectedIndex = index;
                          Navigator.pushNamed(
                              context, RouteList.followedConectFullScreen);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          child: NotificationCard(
                              notificationTitle: obj.newsPost?.title ?? "",
                              writerName:
                                  obj.followerByDetails?.displayName ?? "",
                              favoriteImage: obj.newsPost?.isLike == true
                                  ? ImageConstants.colorlike
                                  : ImageConstants.like,
                              likes:
                                  '${obj.newsPost?.likeCount} ${StringConstants.likess.t(context)}',
                              gallery: obj.newsPost?.thumbNail ?? "",
                              placeHolder: '',
                              bottomLiftRadius: Radius.circular(20),
                              bottomRightRadius: Radius.circular(20),
                              notification_update_time:
                                  Jiffy.parse(obj.newsPost?.createdAt ?? '')
                                      .fromNow()),
                        ),
                      )
                    : SizedBox();
              }),
            ),
    );
  }
}
