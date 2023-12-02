import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/text_styles.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import 'notification_component.dart';
import '../../../view_model/notification_viewmodel.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../core/api_mixin.dart';

class NotificationScreen extends StatelessWidget with BaseContextHelpers {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notificationviewmodel = Provider.of<NotificationViewModel>(context);
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return WillPopScope(
      onWillPop: () => dashBoardViewModel.screensBackAction(),
      child: Scaffold(
          backgroundColor: AppColors.slidercolor.withOpacity(0.3),
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: AppColors.white,
            elevation: 0.5,
            title: Padding(
              padding: const EdgeInsets.only(top: 23, bottom: 21, left: 20),
              child: Text(
                StringConstants.allNotification.t(context),
                style: TextStyles.subtitle(),
              ),
            ),
          ),
          body: RefreshIndicator(
            color: AppColors.app_primary_color,
            onRefresh: () {
              return notificationviewmodel.getMyNotification();
            },
            child: notificationviewmodel.notificationList.isEmpty
                ? Center(
                    child: Text(StringConstants.noNotifications.t(context)),
                  )
                : ListView.builder(
                    itemCount: notificationviewmodel.notificationList.length,
                    itemBuilder: ((context, index) {
                      final objj = notificationviewmodel.notificationList[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        child: NotificationComponent(
                          displayname: objj.likedByDetails?.displayName ?? '',
                          message: objj.message ?? '',
                          content: objj.newsPost?.content ?? '',
                          likes: '${objj.newsPost?.likeCount} ${StringConstants.likess.t(context)}',
                          gallery: objj.newsPost?.thumbNail ?? '',
                          placeHolder: '',
                          notification_update_time:
                              Jiffy.parse(objj.createdAt ?? '').fromNow(),
                          yescount: objj.newsPost?.yesVotesCount ?? 0,
                          maybecount: objj.newsPost?.maybeVotesCount ?? 0,
                          nocount: objj.newsPost?.noVotesCount ?? 0,
                          feedtype: objj.newsPost?.feedType ?? "",
                          ismaybevote: objj.newsPost?.isMayBeVote ??0 ,
                          isyesvote: objj.newsPost?.isYesVote ?? 0,
                          isnovote: objj.newsPost?.isNoVote??0,
                        ),
                      );
                    }),
                  ),
          )),
    );
  }
}
