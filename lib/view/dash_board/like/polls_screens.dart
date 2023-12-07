import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/route_constant.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../../../view_model/likes_view_model.dart';
import '../../widget/polls_component.dart';
import '../../../core/api_mixin.dart';

class PollScreens extends StatelessWidget with BaseContextHelpers {
  const PollScreens({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final pollsviewmodel = Provider.of<LikesViewModel>(context);
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return RefreshIndicator(
      color: AppColors.app_primary_color,
      onRefresh: () {
        return pollsviewmodel.getMyPolls();
      },
      child: pollsviewmodel.pollsList.isEmpty
          ? Center(
              child: Text(StringConstants.noPolls.t(context)),
            )
          : ListView.builder(
              itemCount: pollsviewmodel.pollsList.length,
              itemBuilder: (context, index) {
                final obj = pollsviewmodel.pollsList[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: InkWell(
                    onTap: () {
                      dashBoardViewModel.isSearch = true;
                      pollsviewmodel.SelectedIndex = index;
                      Navigator.pushNamed(
                          context, RouteList.pollsConectFullScreen);
                    },
                    child: PollsComponent(
                      pollTitle: obj.newsPost?.title ?? '',
                      writerName: obj.newsPost?.user?.displayName ?? "",
                      gallery: obj.newsPost?.thumbNail ?? "",
                      voteType: obj.voteType ?? '',
                      activemaybecount: obj.newsPost?.maybeVotesCount ?? 0,
                      activenocount: obj.newsPost?.noVotesCount ?? 0,
                      activeyescount: obj.newsPost?.yesVotesCount ?? 0,
                      postedtime:
                          Jiffy.parse(obj.newsPost?.createdAt ?? '').fromNow(),
                    ),
                  ),
                );
              }),
    );
  }
}
