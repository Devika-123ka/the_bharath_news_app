import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../../../common/constants/image_constants.dart';
import '../../../view_model/likes_view_model.dart';
import '../notifications/notificationcardcomponents.dart';
import '../../../core/api_mixin.dart';

class FollowedScreens extends StatelessWidget with BaseContextHelpers {
  FollowedScreens({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
     final followedViewModel = Provider.of<LikesViewModel>(context);
    return RefreshIndicator(
      onRefresh: () {
          return followedViewModel.getMyFollowers();
        },
        child: followedViewModel.followedList.isEmpty
            ? Center(
                child: Text(StringConstants.noFollowers.t(context)),
              )
       :ListView.builder(
        itemCount: followedViewModel.followedList.length,
        itemBuilder: ((context, index) {
          final obj = followedViewModel.followedList[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: NotificationCard(
                notificationTitle: obj.newsPost?.title??"",
                writerName: obj.followerByDetails?.displayName??"",
                favoriteImage: ImageConstants.favoriteicon,
                likes: '${obj.newsPost?.likeCount} ${StringConstants.likess.t(context)}',
                timeImage: ImageConstants.clockpng,
                gallery: obj.newsPost?.thumbNail??"",
                placeHolder: '',
                bottomLiftRadius: Radius.circular(20),
                bottomRightRadius: Radius.circular(20),
                notification_update_time: Jiffy.parse(obj.newsPost?.createdAt ?? '')
                                .fromNow()),
          );
        }),
      ),
    );
  }
}

