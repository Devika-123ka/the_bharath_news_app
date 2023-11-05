import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';

import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/string_constants.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/likes_view_model.dart';
import '../notifications/notificationcardcomponents.dart';

class LikedFeedScreens extends StatelessWidget with BaseContextHelpers {
  LikedFeedScreens({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final likesViewModel = Provider.of<LikesViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.slidercolor.withOpacity(0.3),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
        elevation: 0.5,
        title: Padding(
          padding: const EdgeInsets.only(top: 23, bottom: 21, left: 20),
          child: Text(
            StringConstants.allLiked.t(context),
          ),
        ),
      ),
      body: RefreshIndicator(
        color: AppColors.app_primary_color,
        onRefresh: () {
          return likesViewModel.getMyLikesList();
        },
        child: likesViewModel.likeList.isEmpty
            ? Center(
                child: Text(StringConstants.noLikes.t(context)),
              )
            : ListView.builder(
                itemCount: likesViewModel.likeList.length,
                itemBuilder: ((context, index) {
                  final obj = likesViewModel.likeList[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    child: NotificationCard(
                        notificationTitle: obj.newsPost?.title ?? '',
                        writerName: obj.newsPost?.user?.displayName ?? '',
                        favoriteImage: ImageConstants.redheart,
                        likes: '${obj.newsPost?.likeCount} like(s)',
                        timeImage: ImageConstants.clockpng,
                        gallery: obj.newsPost?.thumbNail ?? '',
                        placeHolder: '',
                        bottomLiftRadius: Radius.circular(20),
                        bottomRightRadius: Radius.circular(20),
                        notification_update_time:
                            Jiffy.parse(obj.newsPost?.createdAt ?? '')
                                .fromNow()),
                  );
                }),
              ),
      ),
    );
  }
}
