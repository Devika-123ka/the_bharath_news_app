import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../../core/api_mixin.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../view_model/all_feeds_viewmodel.dart';
import '../../../../view_model/dash_board_viewmodel.dart';
import 'tab_bar_view.dart';

class PostUserProfileScreen extends StatelessWidget with BaseContextHelpers {
  const PostUserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allFeedViewModel = Provider.of<AllFeedsViewModel>(context);
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              _dashBoardViewModel.isSearch = false;
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back,
              color: AppColors.app_text_color,
            )),
        title: Text(
          allFeedViewModel.postUserDetails?.response?.displayName ?? '',
          style: TextStyles.body1(),
        ),
       
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                    margin: EdgeInsets.all(6),
                    width: double.infinity,
                    height: 140,
                    decoration: BoxDecoration(
                      //  boxShadow: [
                      //         BoxShadow(
                      //           blurRadius: 0.2,
                      //         )
                      //       ],
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.app_bgcolor),
                      color: AppColors.profilecolor,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: CachedNetworkImage(
                          fit: BoxFit.cover,
                          imageUrl: allFeedViewModel.postUserDetails?.response?.coverImage ?? '',
                          placeholder: (context, url) => Center(
                                  child: const  CupertinoActivityIndicator(
                               // strokeWidth: 2,
                                color: AppColors.app_primary_color,
                              )),
                          errorWidget: (context, url, error) => SizedBox()),
                    )),
                Positioned(
                  bottom: -44,
                  left: 1,
                  right: 1,
                  child: Center(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.app_primary_color,width: 2 ),
                      
                            shape: BoxShape.circle,
                            color: AppColors.app_bgcolor,
                            //  boxShadow: [
                            //   BoxShadow(
                            //     color: AppColors.border_color,
                            //     blurRadius: 2,
                            //   )
                            //]
                            ),
                      child: CircleAvatar(
                          radius: 50,
                          backgroundColor: AppColors.app_bgcolor,
                          child: ClipOval(
                            child: SizedBox(
                              width: 100,
                              height: 100,
                              child: CachedNetworkImage(
                                fit: BoxFit.cover,
                                imageUrl:allFeedViewModel.postUserDetails?.response?.profileImage ?? '',
                                placeholder: (context, url) => Center(
                                    child: const  CupertinoActivityIndicator(
                                 // strokeWidth: 2,
                                  color: AppColors.app_primary_color,
                                )),
                                errorWidget: (context, url, error) =>
                                    SvgPicture.asset(
                                  ImageConstants.emptyuser,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                          )),
                    ),
                  ),
                ),
              ],
            ),
            addVertical(45),
            Expanded(child: TabBarWidget())
          ],
        ),
      ),
    );
  }
}
