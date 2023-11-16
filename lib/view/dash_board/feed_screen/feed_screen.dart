import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import 'ads_screen.dart';
import 'package:url_launcher/link.dart';
import '../../../common/constants/app_colors.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../../../view_model/report_view_model.dart';
import '../../widget/feed_content.dart';

//Feed are three types 1. Ads 2. Feed 3. Poll
class FeedScreen extends StatelessWidget with BaseContextHelpers {
  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        body: PageView(
          onPageChanged: (value) {
            final feed = _dashBoardViewModel.newsData[value];
            Provider.of<ReportViewModel>(context, listen: false).postId =
                feed.id;
            _dashBoardViewModel.currentFeed = feed;
          _dashBoardViewModel.createFeedView(feed.id);
            _dashBoardViewModel.voteNowUpdate(false);
            // call the viewd post api
          },
          scrollDirection: Axis.vertical,
          children: _dashBoardViewModel.newsData
              .map((e) => e.feedType == "Ads"
                  ? Link(
                      target: LinkTarget.defaultTarget,
                      uri: Uri.parse(e.youTubeUrl ?? ""),
                      builder: (BuildContext context,
                              Future<void> Function()? followLink) =>
                          InkWell(
                              splashColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              enableFeedback: false,
                              onTap: followLink,
                              child: AdsScreen(
                                addImageUrl: e.thumbNail ?? '',
                              )),
                    )
                  : FeedContent(
                      title: e.title ?? '',
                      derscription: e.content ?? '',
                      news_image: e.thumbNail ?? '',
                      feedWriterName: e.user?.displayName ?? '',
                      isLike: e.isLike ?? false,
                      postId: e.id,
                      feedType: e.feedType,
                      time: Jiffy.parse(e.createdAt ?? '').fromNow().toLocale().toString(),
                      likeCount: e.likeCount ?? 0,
                      voteType: e.voteType ?? '',
                      yesCount: e.yesVotesCount ?? 0,
                      maybeCount: e.maybeVotesCount ?? 0,
                      noCount: e.noVotesCount ?? 0,
                      contenttype: e.contentType ?? "",
                      videourl: e.youTubeUrl ?? '',
                      prfPic: e.user?.profileImage ?? '',
                      displayName: e.user?.displayName ?? '',
                    ))
              .toList(),
        ),
      ),
    );
  }
}
