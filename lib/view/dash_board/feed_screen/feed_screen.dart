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
    return InkWell(
      onTap: _dashBoardViewModel.toggleBottomNavigationBar,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.app_bgcolor,
          body: PageView(
            scrollDirection: Axis.vertical,
            children: _dashBoardViewModel.newsData
                .map((e) => InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      enableFeedback: false,
                      onTap: _dashBoardViewModel.toggleBottomNavigationBar,
                      child: FeedContent(
                        title: e.title ?? '',
                        derscription: e.content ?? '',
                        news_image: e.thumbNail ?? '',
                        feedWriterName:
                            '${e.user?.firstName ?? ''} ${e.user?.lastName ?? ''}',
                        isLike: e.isLike ?? false,
                        postId: e.id,
                      ),
                    ))
                .toList(),
          ),
        ),
      ),
    );
  }
}
