import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../view_model/dash_board_viewmodel.dart';

class FeedContent extends StatelessWidget with BaseContextHelpers {
  FeedContent(
      {super.key,
      required this.title,
      required this.derscription,
      required this.news_image,
      required this.feedWriterName,
      required this.isLike,
      this.postId});
  final String title;
  final String derscription;
  final String news_image;
  final String feedWriterName;
  final bool isLike;
  final String? postId;

  @override
  Widget build(BuildContext context) {
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: double.infinity,
              height: getSize(context).height * 0.32,
              child: CachedNetworkImage(
                fit: BoxFit.fitHeight,
                imageUrl: news_image,
                placeholder: (context, url) => Center(
                    child: const CircularProgressIndicator(
                        color: AppColors.app_primary_color)),
                errorWidget: (context, url, error) => new Image.asset(
                  ImageConstants.loaderimage,
                  fit: BoxFit.fitHeight,
                  width: 0.3,
                ),
              ),
              decoration: BoxDecoration(
                color: Colors.grey,
              ),
            ),
            Positioned(
                bottom: -22,
                right: 22,
                child: Container(
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.app_bgcolor,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 2,
                          )
                        ]),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      enableFeedback: false,
                      onTap: () {
                        isLike
                            ? dashBoardViewModel.newsUnLike(postId)
                            : dashBoardViewModel.newsLike(postId);
                      },
                      child: Center(
                          child: isLike
                              ? SvgPicture.asset(ImageConstants.colorbglike)
                              : SvgPicture.asset(
                                  ImageConstants.backgroundlike)),
                    )
                    // CircleAvatar(
                    //   radius: 24,
                    //   backgroundColor: AppColors.app_bgcolor,
                    //   child: isLike
                    //      ?
                    //       Icon(
                    //           Icons.favorite,
                    //           color: AppColors.app_primary_color,
                    //         )
                    //       : Icon(
                    //           Icons.favorite_outline_outlined,
                    //           color: AppColors.app_text_color,
                    //         ),
                    // )
                    ))
          ],
        ),
        addVertical(30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            title,
            maxLines: 3,
            style: TextStyles.body2(
                fontWeight: FontWeight.w600, color: AppColors.black),
          ),
        ),
        addVertical(20),
        InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          enableFeedback: false,
          onTap: () {
            dashBoardViewModel.toggleBottomNavigationBar();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              derscription,
              maxLines: 8,
              style: TextStyles.body2(
                  fontSize: 16,
                  color: AppColors.black.withOpacity(0.7),
                  fontWeight: FontWeight.w400),
            ),
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color.fromRGBO(0, 0, 0, 0.16),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                    child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 1.5),
                  child: Text(
                    StringConstants.postBy.t(context),
                    style: TextStyles.caption2(color: AppColors.border_color),
                    textAlign: TextAlign.center,
                  ),
                )),
              ),
              addHorizontal(10),
              Text(
                feedWriterName,
                style: TextStyles.caption2(color: AppColors.border_color),
              )
            ],
          ),
        ),
        addVertical(10),
      ],
    );
  }
}
