import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../core/api_mixin.dart';
import '../../../../view_model/all_feeds_viewmodel.dart';
import '../../../../view_model/dash_board_viewmodel.dart';
import '../../../widget/button.dart';
import '../../../widget/polls_active_component.dart';
import '../../../widget/polls_inactive_component.dart';
// ignore: unused_import

class CreatedPoll extends StatelessWidget with BaseContextHelpers {
  CreatedPoll({super.key});
  final ValueNotifier<int> selecteButtonNotifier = ValueNotifier<int>(0);
  @override
  Widget build(BuildContext context) {
    final allFeedViewModel = Provider.of<AllFeedsViewModel>(context);
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return Column(
      children: [
        ValueListenableBuilder(
            valueListenable: selecteButtonNotifier,
            builder: (context, value, child) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Button(
                            width: (getSize(context).width * 0.4 + 10),
                            buttonHeight: (getSize(context).height * 0.03 + 10),
                            text: StringConstants.active.t(context),
                            btnTxtColor: value == 0
                                ? AppColors.white
                                : AppColors.app_primary_color,
                            primary: value == 0
                                ? AppColors.app_primary_color
                                : AppColors.white,
                            borderRadius: BorderRadius.circular(30),
                            onPressed: () {
                              selecteButtonNotifier.value = 0;
                            allFeedViewModel.getCreatePollsActive();
                            },
                          ),
                          addHorizontal(5),
                          Button(
                            width: (getSize(context).width * 0.4 + 10),
                            buttonHeight: (getSize(context).height * 0.03 + 10),
                            fontSize: 16,
                            text: StringConstants.inActive.t(context),
                            btnTxtColor: value == 1
                                ? AppColors.white
                                : AppColors.app_primary_color,
                            primary: value == 1
                                ? AppColors.app_primary_color
                                : AppColors.white,
                            borderRadius: BorderRadius.circular(30),
                            onPressed: () {
                              selecteButtonNotifier.value = 1;
                            allFeedViewModel.getCreatePollsInActive();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
        ValueListenableBuilder(
          valueListenable: selecteButtonNotifier,
          builder: (context, value, child) => selecteButtonNotifier.value == 0
              ? Expanded(
                  child: allFeedViewModel.pollsActiveList.isEmpty
                      ? Center(child: Text(StringConstants.noDataFound.t(context)))
                      : ListView.builder(
                          itemCount:
                              allFeedViewModel.pollsActiveList.length,
                          itemBuilder: ((context, index) {
                            final obj =
                                allFeedViewModel.pollsActiveList[index];
                            return InkWell(
                              onTap: () {
                              dashBoardViewModel.isSearch = true;
                              dashBoardViewModel.isPostUserProfile = true;
                              allFeedViewModel.SelectedIndex = index;
                              dashBoardViewModel.searchData =
                                  allFeedViewModel.pollsActiveList;
                              Navigator.pushNamed(context,
                                  RouteList.createActivePollFullScreen);
                            },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 18,vertical: 7),
                                child: PollsAciveComponent(
                                    notificationTitle: obj.title ?? '',
                                    writerName:
                                        obj.user?.displayName ?? '',
                                    favoriteImage: ImageConstants.redheart,
                                    like: '${obj.likeCount} ${StringConstants.likess.t(context)}',
                                    timeImage: ImageConstants.clockpng,
                                    gallery: obj.thumbNail ?? '',
                                    bottomLiftRadius: Radius.circular(20),
                                    bottomRightRadius: Radius.circular(20),
                                    notification_update_time:
                                        Jiffy.parse(obj.createdAt ?? '')
                                            .fromNow(),
                                            votetype: obj.voteType,
                                    activeyescount: obj.yesVotesCount??0,
                                    activemaybecount: obj.maybeVotesCount??0,
                                    activenocount: obj.noVotesCount??0),
                              ),
                            );
                          }),
                        ),
                )
              : Expanded(
                  child: allFeedViewModel.pollsInActiveList.isEmpty
                      ? Center(child: Text(StringConstants.noDataFound.t(context)))
                      : ListView.builder(
                          itemCount:
                              allFeedViewModel.pollsInActiveList.length,
                          itemBuilder: ((context, index) {
                            final obj =
                                allFeedViewModel.pollsInActiveList[index];
                            return InkWell( 
                              onTap: () {
                              dashBoardViewModel.isSearch = true;
                              dashBoardViewModel.isPostUserProfile = true;
                              allFeedViewModel.SelectedIndex = index;
                              dashBoardViewModel.searchData =
                                  allFeedViewModel.pollsInActiveList;
                              Navigator.pushNamed(context,
                                  RouteList.createInActivePollFullScreen);
                            },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 7),
                                child: PollsInAciveComponent(
                                    notificationTitle: obj.title ?? '',
                                    writerName:
                                         obj.user?.displayName ?? '',
                                    favoriteImage: ImageConstants.redheart,
                                    like: '${obj.likeCount} ${StringConstants.likess.t(context)}',
                                    timeImage: ImageConstants.clockpng,
                                    gallery: obj.thumbNail ?? '',
                                    bottomLiftRadius: Radius.circular(20),
                                    bottomRightRadius: Radius.circular(20),
                                    notification_update_time:
                                        Jiffy.parse(obj.createdAt ?? '')
                                            .fromNow(),
                                    inactiveyescount: obj.yesVotesCount??0,
                                    inactivemaybecount: obj.maybeVotesCount??0,
                                    inactivenocount:  obj.noVotesCount??0),
                              ),
                            );
                          }),
                        ),
                ),
        )
      ],
    );
  }
}
