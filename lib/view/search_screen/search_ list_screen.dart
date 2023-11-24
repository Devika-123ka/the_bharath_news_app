import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../common/constants/app_colors.dart';
import '../../view_model/dash_board_viewmodel.dart';
import '../../view_model/report_view_model.dart';
import '../widget/feed_content.dart';

class SearchListScreen extends StatelessWidget {
   SearchListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        body: PageView(
          controller: PageController(initialPage: _dashBoardViewModel.selectedIndex),
          onPageChanged: (value) {
            final feed = _dashBoardViewModel.searchData[value];
            Provider.of<ReportViewModel>(context, listen: false).postId =
                feed.id;
           //_dashBoardViewModel.readTheNews(feed.id);
            _dashBoardViewModel.voteNowUpdate(false);
            // call the viewd post api
          },
          scrollDirection: Axis.vertical,
          children: _dashBoardViewModel.searchData
              .map((e) => e.feedType == "Ads"
                  ? SizedBox()
                  : FeedContent(
                      newsData: e,
                    ))
              .toList(),
        ),
      ),
    );
  }
}
