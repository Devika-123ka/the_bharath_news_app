import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../common/constants/app_colors.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../../widget/feed_content.dart';

class FeedScreen extends StatelessWidget with BaseContextHelpers {
  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        body: PageView(
          scrollDirection: Axis.vertical,
          children: _dashBoardViewModel.feedData!
              .map((e) => FeedContent(
                  title: e.title ?? '',
                  derscription: e.description ?? '',
                  news_image: e.url ?? '',
                  feedWriterName: e.source ?? ''))
              .toList(),
        ),
      ),
    );
  }
}
