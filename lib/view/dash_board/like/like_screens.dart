import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/route_constant.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/string_constants.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../../../view_model/likes_view_model.dart';
import '../notifications/notificationcardcomponents.dart';

class LikedFeedScreens extends StatelessWidget with BaseContextHelpers {
   LikedFeedScreens({
    super.key,
  });

  @override
  Widget build(BuildContext context,) {
    final likesViewModel = Provider.of<LikesViewModel>(context);
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return  RefreshIndicator(
      color: AppColors.app_primary_color,
        onRefresh: () {
          return likesViewModel.getMyLikesList();
        },
        child: likesViewModel.likeList.isEmpty
            ? Center(
                child: Text(StringConstants.noLikes.t(context)),
              )
            : ListView.builder(
                itemCount: likesViewModel.likeList.length,
                itemBuilder: ((context, index) {
                  final obj = likesViewModel.likeList[index];
                  return InkWell(
                    onTap: () {
                      dashBoardViewModel.isSearch = true;
                      likesViewModel.SelectedIndex = index;
                      Navigator.pushNamed(context, RouteList.likeFullDetailsScreen);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      child: NotificationCard(
                          notificationTitle: obj.newsPost?.title ?? '',
                          writerName: obj.newsPost?.user?.displayName ?? '',
                          favoriteImage: ImageConstants.colorlike,
                          likes: '${obj.newsPost?.likeCount} ${StringConstants.likess.t(context)}',
                          gallery: obj.newsPost?.thumbNail ?? '',
                          placeHolder: '',
                          bottomLiftRadius: Radius.circular(20),
                          bottomRightRadius: Radius.circular(20),
                          notification_update_time:
                              Jiffy.parse(obj.newsPost?.createdAt ?? '')
                                  .fromNow()),
                    ),
                  );
                }),
              ),
      );
    
  }
}
