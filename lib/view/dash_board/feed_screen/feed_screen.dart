import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view/dash_board/feed_screen/ads_screen.dart';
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
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        body: PageView(
          scrollDirection: Axis.vertical,
          children: _dashBoardViewModel.newsData
              .map((e) => e.feedType == "Ads"
                  ?   Link(
                    target: LinkTarget.self,
                    uri: Uri.parse(e.thumbNail??""),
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
