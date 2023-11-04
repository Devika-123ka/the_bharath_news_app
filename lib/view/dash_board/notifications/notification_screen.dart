import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/image_constants.dart';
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
    return Scaffold(
        backgroundColor: AppColors.slidercolor.withOpacity(0.3),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.white,
          elevation: 0.5,
          title: Padding(
            padding: const EdgeInsets.only(top: 23, bottom: 21, left: 20),
            child: Text(
              StringConstants.allNotification.t(context),
            ),
          ),
        ),
        body: RefreshIndicator(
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
                        favoriteImage: ImageConstants.favoriteicon,
                        likes: '${objj.newsPost?.likeCount} like(s)',
                        timeImage: ImageConstants.clockpng,
                        gallery: objj.newsPost?.thumbNail ?? '',
                        placeHolder: '',
                        bottomLiftRadius: Radius.circular(20),
                        bottomRightRadius: Radius.circular(20),
                        notification_update_time:
                            Jiffy.parse(objj.createdAt ?? '').fromNow(),
                        yescount: objj.newsPost?.yesVotesCount ?? 0,
                        maybecount: objj.newsPost?.maybeVotesCount ?? 0,
                        nocount: objj.newsPost?.noVotesCount ?? 0,
                        useropinionlogo: ImageConstants.clockpng,
                        useropininontext: ImageConstants.clockpng,
                        postedtime: Jiffy.parse(objj.createdAt ?? '').fromNow(),
                        timeicon: ImageConstants.clockpng,
                      ),
                    );
                  }),
                ),
        ));
  }
}
