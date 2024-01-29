import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view/dash_board/feed_screen/poll_multiselection_screen.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/route_constant.dart';
import '../../../view_model/all_feeds_viewmodel.dart';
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
    final allFeedViewModel = Provider.of<AllFeedsViewModel>(context);
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: AppColors.app_bgcolor,
        body: PageView(
          onPageChanged: (value) {
            final feed = _dashBoardViewModel.newsData[value];
            Provider.of<ReportViewModel>(context, listen: false).postId =
                feed.id;
            _dashBoardViewModel.currentFeed = feed;
        //    _dashBoardViewModel.readTheNews(feed.id);
            _dashBoardViewModel.voteNowUpdate(false);
          _dashBoardViewModel.isvotedpoll=false ;   
            // call the viewd post api
          },
          controller: _dashBoardViewModel.pageController,
          scrollDirection: Axis.vertical,
          children: _dashBoardViewModel.newsData
              .map((e) => _dashBoardViewModel.newsData.isEmpty
                  ? Center(
                      child: Text(StringConstants.Nofeedorpolls.t(context)),
                    )
                  : e.feedType == "Ads"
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
                      : e.feedType=="pollMultisection"? 
                      PollMultiSelection(newsData: e,)
                      : GestureDetector(
                          onHorizontalDragUpdate: (details) {
                            allFeedViewModel.getPostUserFeeds(
                                context, e.user?.id ?? '');
                            allFeedViewModel.getPostUserPolls(
                                context, e.user?.id ?? '');
                            allFeedViewModel
                                .getPostUserProfile(e.user?.id ?? '');
                            Navigator.pushNamed(
                                context, RouteList.postUserProfileScreen);
                          },
                          child:
                          FeedContent(
                            newsData: e,
                          )
                          )
                          )
              .toList(),
        ),
      ),
    );
  }
}
