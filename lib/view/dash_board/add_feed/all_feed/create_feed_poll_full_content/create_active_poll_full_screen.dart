import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../common/constants/app_colors.dart';
import '../../../../../view_model/dash_board_viewmodel.dart';
import '../../../../../view_model/report_view_model.dart';
import '../../../../widget/feed_content.dart';

class CreateActivePollFullScreen extends StatelessWidget {
  const CreateActivePollFullScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return WillPopScope(
      onWillPop: () =>
          _dashBoardViewModel.searchScreenDefaultBackAction(context),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.app_bgcolor,
          body: PageView(
            controller:
                PageController(initialPage: _dashBoardViewModel.selectedIndex),
            onPageChanged: (value) {
              final feed = _dashBoardViewModel.searchData[value];
              Provider.of<ReportViewModel>(context, listen: false).postId =
                  feed.id;
              _dashBoardViewModel.voteNowUpdate(false);
            },
            scrollDirection: Axis.vertical,
            children: _dashBoardViewModel.searchData
                .map((e) => FeedContent(
                      newsData: e,
                    ))
                .toList(),
          ),
        ),
      ),
    );
  }
}
