import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../view_model/all_feeds_viewmodel.dart';
import '../../../../view_model/dash_board_viewmodel.dart';
import '../../../widget/active_feeds_component.dart';

class PostUserFeeds extends StatelessWidget {
  const PostUserFeeds({super.key});

  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    final allFeedViewModel = Provider.of<AllFeedsViewModel>(context);
    return allFeedViewModel.postUserFeedsList.isEmpty
        ? Center(child: Text(StringConstants.noDataFound.t(context)))
        : ListView.builder(
            itemCount: allFeedViewModel.postUserFeedsList.length,
            itemBuilder: ((context, index) {
              final obj = allFeedViewModel.postUserFeedsList[index];
              return InkWell(
                onTap: () {
                  _dashBoardViewModel.isSearch = true;
                  _dashBoardViewModel.isPostUserProfile = true;
                  _dashBoardViewModel.selectedIndex = index;
                  _dashBoardViewModel.searchData =
                      allFeedViewModel.postUserFeedsList;
                  Navigator.pushNamed(
                      context, RouteList.postUserFeedFullDetailsScreen);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: ActiveFeedComponent(
                      notificationTitle: obj.title ?? '',
                      writerName: '${obj.user?.displayName ?? ''} ',
                      isLike: obj.isLike ?? false,
                      like:
                          '${obj.likeCount} ${StringConstants.likess.t(context)}',
                      timeImage: ImageConstants.clockpng,
                      gallery: obj.thumbNail ?? '',
                      placeHolder: '',
                      bottomLiftRadius: Radius.circular(20),
                      bottomRightRadius: Radius.circular(20),
                      notification_update_time:
                          '${Jiffy.parse(obj.createdAt ?? '').H} ${StringConstants.hrsAgo.t(context)}'),
                ),
              );
            }),
          );
  }
}
