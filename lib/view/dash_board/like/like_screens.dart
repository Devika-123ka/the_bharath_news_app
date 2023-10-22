import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/constantdata.dart';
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
        onRefresh: () {
          return likesViewModel.GetMyLikesList();
        },
        child: ListView.builder(
          itemCount: likesViewModel.likeList.length,
          itemBuilder: ((context, index) {
            final obj = likesViewModel.likeList[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: NotificationCard(
                  notificationTitle: obj.newsPost?.title ?? '',
                  writerName: constantData.WriterName[index],
                  favoriteImage: ImageConstants.favoriteicon,
                  likes: '2 likes',
                  timeImage: ImageConstants.clockpng,
                  gallery: obj.newsPost?.thumbNail ?? '',
                  placeHolder: constantData.PlaceHolder[index],
                  bottomLiftRadius: Radius.circular(20),
                  bottomRightRadius: Radius.circular(20),
                  notification_update_time: constantData.UpdateTime[index]),
            );
          }),
        ),
      ),
    );
  }
}
