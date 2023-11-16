import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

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
  FeedContent(
      {super.key,
      required this.title,
      required this.derscription,
      required this.news_image,
      required this.feedWriterName,
      required this.isLike,
      required this.likeCount,
      required this.time,
      this.feedType,
      this.contenttype,
      required this.videourl,
      required this.voteType,
      required this.yesCount,
      required this.maybeCount,
      required this.noCount,
      required this.prfPic,
      required this.displayName,
      this.postId});
  final String title;
  final String derscription;
  final String news_image;
  final String feedWriterName;
  final bool isLike;
  final String? postId;
  final String? feedType;
  final String? contenttype;
  final String videourl;
  final int likeCount;
  final String time;
  final String voteType;
  final int yesCount;
  final int maybeCount;
  final int noCount;
  final String prfPic;
  final String displayName;

  @override
  Widget build(BuildContext context) {
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        dashBoardViewModel.isBottomNavigationBarVisible
            ? Container(
                color: AppColors.black,
                height: 58,
              )
            : HeaderComponent(
                prfPic: prfPic,
                displayName: displayName,
              ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: double.infinity,
              height: getSize(context).height * 0.32,
              child: contenttype == "Image"
                  ? CachedNetworkImage(
                      fit: BoxFit.fitHeight,
                      imageUrl: news_image,
                      placeholder: (context, url) => Center(
                          child: const CircularProgressIndicator(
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
                              'No Image',
                              style: TextStyles.body2(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.white),
                            )
                          ],
                        ),
                      ),
                    )
                  : youtubeFeedVideos(videoURL: videourl),
              decoration: BoxDecoration(
                color: Colors.grey,
              ),
            ),
            feedType == 'Feed'
                ? Positioned(
                    bottom: -22,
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
                            isLike
                                ? dashBoardViewModel.newsUnLike(postId)
                                : dashBoardViewModel.newsLike(postId);
                          },
                          child: Center(
                              child: isLike
                                  ? SvgPicture.asset(ImageConstants.colorbglike)
                                  : SvgPicture.asset(
                                      ImageConstants.backgroundlike)),
                        )))
                : SizedBox()
          ],
        ),
        addVertical(30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            title,
            maxLines: 3,
            style: TextStyles.body2(
                fontWeight: FontWeight.w600, color: AppColors.black),
          ),
        ),
        addVertical(20),
        InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          enableFeedback: false,
          onTap: () {
            dashBoardViewModel.toggleBottomNavigationBar();
            Provider.of<ReportViewModel>(context, listen: false).postId =
                postId;
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              derscription,
              maxLines: 8,
              style: TextStyles.body2(
                  fontSize: 16,
                  color: AppColors.black.withOpacity(0.7),
                  fontWeight: FontWeight.w400),
            ),
          ),
        ),
        Spacer(),
        feedType == "Feed"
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
                          feedWriterName,
                          style: TextStyles.caption2(
                              color: AppColors.border_color),
                        )
                      ],
                    ),
                  )
                : FeedLikeShareComponent(
                    time: time,
                    likeCount: likeCount,
                  )
            : feedType == "Poll"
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
                              feedWriterName,
                              style: TextStyles.caption2(
                                  color: AppColors.border_color),
                            )
                          ],
                        ),
                      )
                    : voteType == ''
                        ? dashBoardViewModel.isVoteNow
                            ? UserVoteComponent(
                                postId: postId,
                                voteType: voteType,
                                yesCount: yesCount,
                                maybeCount: maybeCount,
                                noCount: noCount,
                              )
                            : VoteComponent()
                        : UserVoteComponent(
                            postId: postId,
                            voteType: voteType,
                            yesCount: yesCount,
                            maybeCount: maybeCount,
                            noCount: noCount,
                          )
                /*FeedLikeShareComponent(
                            time: time,
                            likeCount: likeCount,
                          )*/
                : SizedBox(),
        addVertical(10),
      ],
    );
  }
}
