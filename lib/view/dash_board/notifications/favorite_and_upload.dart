import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../common/constants/image_constants.dart';
import '../../../core/api_mixin.dart';

class FavoriteAndTime extends StatelessWidget with BaseContextHelpers {
  const FavoriteAndTime({
    super.key,
    required this.favoriteImage,
    required this.likes,
    required this.notification_update_time,
  });
  final String favoriteImage;
  final String likes;
  final String notification_update_time;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          favoriteImage,
          height: getSize(context).height * 0.02,
          width: getSize(context).height * 0.02,
        ),
        addHorizontal(3),
        Text(likes),
        Spacer(),
        Image.asset(
          ImageConstants.clockpng,
          height: getSize(context).height * 0.02,
          width: getSize(context).height * 0.02,
        ),
        addHorizontal(3),
        Text(notification_update_time),
      ],
    );
  }
}
