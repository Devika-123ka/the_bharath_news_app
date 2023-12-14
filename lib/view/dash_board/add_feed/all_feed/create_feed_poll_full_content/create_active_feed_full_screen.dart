import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../../../../common/extenstions/string_extenstions.dart';
import '../../../../../common/constants/app_colors.dart';
import '../../../../../common/constants/image_constants.dart';
import '../../../../../common/constants/string_constants.dart';
import '../../../../../common/constants/text_styles.dart';
import '../../../../../core/api_mixin.dart';
import '../../../../../view_model/all_feeds_viewmodel.dart';
import '../../../../../view_model/dash_board_viewmodel.dart';
import '../../../../../view_model/report_view_model.dart';
import '../../../../widget/header_component.dart';
import '../../../../widget/youtube_video_component.dart';
import '../../../bottom_navigation_bar/feed_like_share_component.dart';

class CreateActiveFeedFullScreen extends StatelessWidget
    with BaseContextHelpers {
  const CreateActiveFeedFullScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allFeedViewModel = Provider.of<AllFeedsViewModel>(context);
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);

    return WillPopScope(
      onWillPop: () =>
          dashBoardViewModel.searchScreenDefaultBackAction(context),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.app_bgcolor,
          body: PageView(
            controller:
                PageController(initialPage: allFeedViewModel.SelectedIndex),
            scrollDirection: Axis.vertical,
            children: allFeedViewModel.feedNewsActiveList
                .map((e) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: double.infinity,
                              height: getSize(context).height * 0.34,
                              child: e.contentType == "Image"
                                  ? CachedNetworkImage(
                                      fit: BoxFit.fitHeight,
                                      imageUrl: e.thumbNail ?? '',
                                      placeholder: (context, url) => Center(
                                          child:
                                              const CupertinoActivityIndicator(
                                                  color: AppColors
                                                      .app_primary_color)),
                                      errorWidget: (context, url, error) =>
                                          Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 60,
                                                      vertical: 30),
                                              child: new Image.asset(
                                                ImageConstants.logo,
                                                fit: BoxFit.fitWidth,
                                              ),
                                            ),
                                            Text(
                                              StringConstants.noImage.t(context),
                                              style: TextStyles.body2(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w500,
                                                  color: AppColors.white),
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  : youtubeFeedVideos(
                                      videoURL: e.youTubeUrl ?? ''),
                              decoration: BoxDecoration(
                                color: Colors.grey,
                              ),
                            ),
                            allFeedViewModel.hideShareComponent
                                ? Positioned(
                                    left: 16,
                                    top: 10,
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.pop(context);
                                        dashBoardViewModel.isSearch = false;
                                      },
                                      child: CircleAvatar(
                                        radius: 22,
                                        backgroundColor: AppColors.white,
                                        child: Icon(
                                          Icons.arrow_back,
                                          color: AppColors.app_text_color,
                                        ),
                                      ),
                                    ),
                                  )
                                : Positioned(
                                    left: 0,
                                    right: 0,
                                    top: 0,
                                    child: HeaderComponent(
                                      prfPic: e.user?.profileImage ?? '',
                                      displayName: e.user?.displayName ?? '',
                                      postId: e.user?.id ?? '',
                                    ),
                                  )
                          ],
                        ),
                        Stack(
                          alignment: AlignmentDirectional.centerStart,
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: double.infinity,
                              height: getSize(context).height * 0.06,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Image.asset(
                                      ImageConstants.logo,
                                      height: getSize(context).height * 0.25,
                                      width: getSize(context).width * 0.25,
                                    )),
                              ),
                              color: AppColors.app_primary_color,
                            ),
                            Positioned(
                                top: -24,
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
                                        e.isLike ?? false
                                            ? dashBoardViewModel
                                                .newsUnLike(e.id)
                                            : dashBoardViewModel.newsLike(e.id);
                                      },
                                      child: Center(
                                          child: e.isLike ?? false
                                              ? SvgPicture.asset(
                                                  ImageConstants.colorbglike)
                                              : SvgPicture.asset(ImageConstants
                                                  .backgroundlike)),
                                    )))
                          ],
                        ),
                        addVertical(10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            e.title ?? '',
                            maxLines: 3,
                            style: TextStyles.body2(
                                fontWeight: FontWeight.w600,
                                color: AppColors.black),
                          ),
                        ),
                        addVertical(20),
                        InkWell(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          enableFeedback: false,
                          onTap: () {
                            dashBoardViewModel.isSearch = true;
                            allFeedViewModel.hideShareHeaderUpdate();
                            Provider.of<ReportViewModel>(context, listen: false)
                                .postId = e.id;
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              e.content ?? '',
                              maxLines: 8,
                              style: TextStyles.body2(
                                  fontSize: 16,
                                  color: AppColors.black.withOpacity(0.7),
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                        ),
                        Spacer(),
                        allFeedViewModel.hideShareComponent
                            ? Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Row(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Color.fromRGBO(0, 0, 0, 0.16),
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                      child: Center(
                                          child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 9, vertical: 1.5),
                                        child: Text(
                                          StringConstants.postBy.t(context),
                                          style: TextStyles.caption2(
                                              color: AppColors.border_color),
                                          textAlign: TextAlign.center,
                                        ),
                                      )),
                                    ),
                                    addHorizontal(10),
                                    Text(
                                      e.user?.displayName ?? '',
                                      style: TextStyles.caption2(
                                          color: AppColors.border_color),
                                    )
                                  ],
                                ),
                              )
                            : FeedLikeShareComponent(
                                time:
                                    '${Jiffy.parse(e.createdAt ?? '').H} hrs ago',
                                shareUrl: e.shareUrl ?? '',
                                likeCount: e.likeCount ?? 0,
                                postId: e.id ?? "",
                                imageurl: e.thumbNail ?? '',
                                title: e.title ?? '',
                                contentType: e.contentType ?? '',
                              ),
                        addVertical(10),
                      ],
                    ))
                .toList(),
          ),
        ),
      ),
    );
  }
}
