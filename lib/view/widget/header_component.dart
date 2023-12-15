import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../common/constants/string_constants.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/route_constant.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';
import '../../view_model/all_feeds_viewmodel.dart';
import '../../view_model/create_feed_viewmodel.dart';
import '../../view_model/dash_board_viewmodel.dart';

class HeaderComponent extends StatelessWidget with BaseContextHelpers {
  final String prfPic;
  final String displayName;
  final String postId;
  const HeaderComponent(
      {super.key,
      required this.prfPic,
      required this.displayName,
      required this.postId});

  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    final allFeedViewModel = Provider.of<AllFeedsViewModel>(context);
    return Container(
      color: AppColors.black,
      height: 58,
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 8),
        child: Row(
          children: [
            _dashBoardViewModel.isSearch
                ? Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: InkWell(
                      onTap: () {
                        _dashBoardViewModel.isSearch = false;
                        _dashBoardViewModel.isPostUserProfile = false;
                        Navigator.pop(context);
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
                : SizedBox(),
            InkWell(
                onTap: _dashBoardViewModel.isPostUserProfile
                    ? () {
                        Navigator.pop(context);
                      }
                    : () {
                        allFeedViewModel.getPostUserFeeds(context, postId);
                        allFeedViewModel.getPostUserPolls(context, postId);
                        allFeedViewModel.getPostUserProfile(postId);
                        Navigator.pushNamed(
                            context, RouteList.postUserProfileScreen);
                      },
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      child: ClipOval(
                          child: prfPic.isEmpty
                              ? SvgPicture.asset(
                                  ImageConstants.emptyuser,
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.cover,
                                )
                              : Image.network(
                                  prfPic,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                )),
                    ),
                    addHorizontal(8),
                    Text(
                      displayName,
                      style: TextStyles.body3(
                          fontWeight: FontWeight.w400,
                          color: AppColors.error_message_color),
                    ),
                  ],
                )),
            Spacer(),
            _dashBoardViewModel.isSearch
                ? SizedBox()
                : InkWell(
                    onTap: () {
                      _dashBoardViewModel.isSearch
                          ? Navigator.pop(context)
                          : Navigator.pushNamed(
                              context, RouteList.searchScreen);
                    },
                    child: Icon(
                      Icons.search,
                      color: AppColors.white,
                    ),
                  ),
            _dashBoardViewModel.isSearch
                ? SizedBox()
                : PopupMenuButton(
                    color: AppColors.white,
                    itemBuilder: (BuildContext context) => <PopupMenuEntry>[
                          PopupMenuItem(
                              onTap: () {
                                Provider.of<CreateFeedViewModel>(context,
                                        listen: false)
                                    .isChangePreference = true;
                                Provider.of<CreateFeedViewModel>(context,
                                        listen: false)
                                    .getAllPreferencesdata();
                                Navigator.pushNamed(
                                    context, RouteList.selectNewsPreference);
                              },
                              child: Text(
                                StringConstants.changePreference.t(context),
                                style: TextStyles.body2(
                                    color: AppColors.menutextcolor),
                              )),
                          PopupMenuItem(
                              onTap: () {
                                _dashBoardViewModel.getAllFeeds(1, 10);
                              },
                              child: Text(
                                StringConstants.refreshPage.t(context),
                                style: TextStyles.body2(
                                    color: AppColors.menutextcolor),
                              )),
                        ])
          ],
        ),
      ),
    );
  }
}
