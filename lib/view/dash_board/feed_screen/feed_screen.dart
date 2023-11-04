import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view/dash_board/feed_screen/ads_screen.dart';
import 'package:the_bharat_news_app/view/widget/header_component.dart';
import 'package:the_bharat_news_app/view_model/profile_view_model.dart';
import 'package:the_bharat_news_app/view_model/report_view_model.dart';
import 'package:url_launcher/link.dart';

import '../../../common/constants/app_colors.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../../widget/feed_content.dart';

//Feed are three types 1. Ads 2. Feed 3. Poll
class FeedScreen extends StatelessWidget with BaseContextHelpers {
  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    final _profileViewModel = Provider.of<ProfileViewModel>(context);
    int selectedIndex = 0; 
    final obj = _dashBoardViewModel.newsData[selectedIndex];
     
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        appBar: AppBar(toolbarHeight: 60,
        backgroundColor: AppColors.black,
          title: _dashBoardViewModel.isBottomNavigationBarVisible
              ? null
              : HeaderComponent(
                 username:obj.user?.displayName??"",
          //        _dashBoardViewModel.newsData.isNotEmpty && selectedIndex < _dashBoardViewModel.newsData.length
          // ? _dashBoardViewModel.newsData[selectedIndex].user?.displayName ?? ""
          // : "",
                 // username:_dashBoardViewModel.newsData.first.user?.displayName ?? "",
                  userdp: _profileViewModel.profilePic??"",
                ),
        ),
        body: PageView(
          scrollDirection: Axis.vertical,
          children: _dashBoardViewModel.newsData
              .map((e) => e.feedType == "Ads"
                  ? Link(
                      target: LinkTarget.self,
                      uri: Uri.parse(e.youTubeUrl??""),
                      builder: (BuildContext context,
                              Future<void> Function()? followLink) =>
                          InkWell(
                              splashColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              enableFeedback: false,
                              onTap: followLink,
                              //load the url in mobile browser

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
                    ))
    .toList(),

        ),
      ),
    );
  }
}
