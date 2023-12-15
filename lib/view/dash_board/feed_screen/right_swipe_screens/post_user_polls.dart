import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../view_model/all_feeds_viewmodel.dart';
import '../../../../view_model/dash_board_viewmodel.dart';
import '../../../widget/polls_active_component.dart';

class PostUserPolls extends StatelessWidget {
  const PostUserPolls({super.key});

  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    final allFeedViewModel = Provider.of<AllFeedsViewModel>(context);
    return allFeedViewModel.postUserPollsList.isEmpty
        ? Center(child: Text(StringConstants.noDataFound.t(context)))
        : ListView.builder(
            itemCount: allFeedViewModel.postUserPollsList.length,
            itemBuilder: ((context, index) {
              final obj = allFeedViewModel.postUserPollsList[index];
              return InkWell(
                onTap: () {
                  _dashBoardViewModel.isSearch = true;
                  _dashBoardViewModel.isPostUserProfile = true;
                  _dashBoardViewModel.selectedIndex = index;
                  _dashBoardViewModel.searchData =
                      allFeedViewModel.postUserPollsList;
                  Navigator.pushNamed(
                      context, RouteList.postUserPollFullDetailsScreen);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: PollsAciveComponent(
                      notificationTitle: obj.title ?? '',
                      votetype: obj.voteType,
                      writerName: obj.user?.displayName ?? '',
                      favoriteImage: ImageConstants.redheart,
                      like:
                          '${obj.likeCount} ${StringConstants.likess.t(context)}',
                      timeImage: ImageConstants.clockpng,
                      gallery: obj.thumbNail ?? '',
                      bottomLiftRadius: Radius.circular(20),
                      bottomRightRadius: Radius.circular(20),
                      notification_update_time:
                          '${Jiffy.parse(obj.createdAt ?? '').H} ${StringConstants.hrsAgo.t(context)}',
                      activeyescount: obj.yesVotesCount ?? 0,
                      activemaybecount: obj.maybeVotesCount ?? 0,
                      activenocount: obj.noVotesCount ?? 0),
                ),
              );
            }),
          );
  }
}
