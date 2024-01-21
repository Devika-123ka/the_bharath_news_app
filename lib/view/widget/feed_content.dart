import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../models/response/all_news_resp.dart';
import 'header_component.dart';
import 'youtube_video_component.dart';
import '../dash_board/bottom_navigation_bar/feed_like_share_component.dart';
import 'user_vote_component.dart';
import '../../view_model/report_view_model.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../view_model/dash_board_viewmodel.dart';
import 'vote_component.dart';

// ignore: must_be_immutable
class FeedContent extends StatelessWidget with BaseContextHelpers {
  FeedContent({super.key, required this.newsData});
  final NewsResponse newsData;

  @override
  Widget build(BuildContext context) {
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  height: getSize(context).height * 0.32,
                  child: newsData.contentType == "Image"
                      ? CachedNetworkImage(
                          fit: BoxFit.fitHeight,
                          imageUrl: newsData.thumbNail ?? '',
                          placeholder: (context, url) => Center(
                              child: const CupertinoActivityIndicator(
                                  color: AppColors.app_primary_color)),
                          errorWidget: (context, url, error) => Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 60, vertical: 30),
                                  child: new Image.asset(
                                    ImageConstants.logo,
                                    fit: BoxFit.fitWidth,
                                  ),
                                ),
                                Text(
                                  StringConstants.noImage.t(context),
                                  style: TextStyles.body2(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.white),
                                )
                              ],
                            ),
                          ),
                        )
                      : youtubeFeedVideos(videoURL: newsData.youTubeUrl ?? ''),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                  ),
                ),
                dashBoardViewModel.isBottomNavigationBarVisible
                    ? dashBoardViewModel.isSearch
                        ? Positioned(
                            left: 16,
                            top: 10,
                            child: InkWell(
                              onTap: () => Navigator.pop(context),
                              child: CircleAvatar(
                                radius: 22,
                                backgroundColor: AppColors.white,
                                child: Icon(
                                  Icons.arrow_back,
                                  color: AppColors.app_text_color,
                                ),
                              ),
                            ),
                          )
                        : SizedBox()
                    : Positioned(
                        left: 0,
                        right: 0,
                        top: 0,
                        child: HeaderComponent(
                          prfPic: newsData.user?.profileImage ?? '',
                          displayName: newsData.user?.displayName ?? '',
                          postId: newsData.user?.id ?? '',
                        ),
                      ),
              ],
            ),
            Stack(
              alignment: AlignmentDirectional.centerStart,
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  height: getSize(context).height * 0.06,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Align(
                        alignment: Alignment.centerLeft,
                        child: Image.asset(
                          ImageConstants.logo,
                          height: getSize(context).height * 0.25,
                          width: getSize(context).width * 0.25,
                        )),
                  ),
                  color: AppColors.app_primary_color,
                ),
                newsData.feedType == 'Feed'
                    ? Positioned(
                        top: -24,
                        right: 22,
                        child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.app_bgcolor,
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 2,
                                  )
                                ]),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              enableFeedback: false,
                              onTap: () {
                                newsData.isLike ?? false
                                    ? dashBoardViewModel.newsUnLike(newsData.id)
                                    : dashBoardViewModel.newsLike(newsData.id);
                              },
                              child: Center(
                                  child: newsData.isLike ?? false
                                      ? SvgPicture.asset(
                                          ImageConstants.colorbglike)
                                      : SvgPicture.asset(
                                          ImageConstants.backgroundlike)),
                            )))
                    : SizedBox(),
              ],
            ),
            addVertical(10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                newsData.title ?? '',
                maxLines: 3,
                style: TextStyles.body2(fontSize: 18,
                    fontWeight: FontWeight.w600, color: AppColors.black),
              ),
            ),
            addVertical(10),
            InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              enableFeedback: false,
              onTap: () {
                dashBoardViewModel.toggleBottomNavigationBar();
                dashBoardViewModel.voteNowUpdate(false);
                Provider.of<ReportViewModel>(context, listen: false).postId =
                    newsData.id;
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  newsData.content ?? '',
                  maxLines: 10,
                  style: TextStyles.body2(
                      fontSize: 16,
                      color: AppColors.black.withOpacity(0.7),
                      fontWeight: FontWeight.w400),
                ),
              ),
            ),
            Spacer(),
          ],
        ),
        Positioned(
          left: 1,
          right: 1,
          bottom: 10,
          child: newsData.feedType == "Feed"
              ? dashBoardViewModel.isBottomNavigationBarVisible
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(0, 0, 0, 0.16),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                                child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 1.5),
                              child: Text(
                                StringConstants.postBy.t(context),
                                style: TextStyles.caption2(
                                    color: AppColors.border_color),
                                textAlign: TextAlign.center,
                              ),
                            )),
                          ),
                          addHorizontal(10),
                          Text(
                            newsData.user?.displayName ?? '',
                            style: TextStyles.caption2(
                                color: AppColors.border_color),
                          )
                        ],
                      ),
                    )
                  : FeedLikeShareComponent(
                      time:
                          '${Jiffy.parse(newsData.createdAt ?? '').H} ${StringConstants.hrsAgo.t(context)}',
                      shareUrl: newsData.shareUrl ?? '',
                      likeCount: newsData.likeCount ?? 0,
                      postId: newsData.id ?? "",
                      imageurl: newsData.thumbNail ?? '',
                      title: newsData.title ?? '',
                      contentType: newsData.contentType ?? '',
                    )
              : newsData.feedType == "Poll"
                  ? dashBoardViewModel.isBottomNavigationBarVisible
                      ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Color.fromRGBO(0, 0, 0, 0.16),
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: Center(
                                    child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 9, vertical: 1.5),
                                  child: Text(
                                    StringConstants.pollBy.t(context),
                                    style: TextStyles.caption2(
                                        color: AppColors.border_color),
                                    textAlign: TextAlign.center,
                                  ),
                                )),
                              ),
                              addHorizontal(10),
                              Text(
                                newsData.user?.displayName ?? '',
                                style: TextStyles.caption2(
                                    color: AppColors.border_color),
                              )
                            ],
                          ),
                        )
                      : newsData.voteType == null
                          ? dashBoardViewModel.isVoteNow
                              ? UserVoteComponent(
                                  postId: newsData.id,
                                  voteType: newsData.voteType ?? '',
                                  yesCount: newsData.yesVotesCount ?? 0,
                                  maybeCount: newsData.maybeVotesCount ?? 0,
                                  noCount: newsData.noVotesCount ?? 0,
                                )
                              : VoteComponent()
                          : dashBoardViewModel.isVoteNow
                              ? UserVoteComponent(
                                  postId: newsData.id,
                                  voteType: newsData.voteType ?? '',
                                  yesCount: newsData.yesVotesCount ?? 0,
                                  maybeCount: newsData.maybeVotesCount ?? 0,
                                  noCount: newsData.noVotesCount ?? 0,
                                )
                              : Column(
                                  children: [
                                    FeedLikeShareComponent(
                                      time:
                                          '${Jiffy.parse(newsData.createdAt ?? '').H} hrs ago',
                                      shareUrl: newsData.shareUrl ?? '',
                                      likeCount: newsData.likeCount ?? 0,
                                      postId: newsData.id ?? "",
                                      imageurl: newsData.thumbNail ?? '',
                                      title: newsData.title ?? '',
                                      contentType: newsData.contentType ?? '',
                                    ),
                                    addVertical(10),
                                    UserVoteComponent(
                                      postId: newsData.id,
                                      voteType: newsData.voteType ?? '',
                                      yesCount: newsData.yesVotesCount ?? 0,
                                      maybeCount: newsData.maybeVotesCount ?? 0,
                                      noCount: newsData.noVotesCount ?? 0,
                                    )
                                  ],
                                )
                  : SizedBox(),
        )
      ],
    );
  }
}
