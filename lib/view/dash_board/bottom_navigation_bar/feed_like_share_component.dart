import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/image_constants.dart';
import '../../../core/api_mixin.dart';
import '../../../utils/alert_dialog.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/text_styles.dart';
import '../../../view_model/dash_board_viewmodel.dart';

class FeedLikeShareComponent extends StatelessWidget with BaseContextHelpers {
  const FeedLikeShareComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    final createdAt = _dashBoardViewModel.currentFeed?.createdAt ?? '';
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 1,
              )
            ],
            borderRadius: BorderRadius.circular(25),
            color: AppColors.footerbgcolor),
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              rowWidget(
                 ImageConstants.clockpng,
                  createdAt.isNotEmpty
                      ? Jiffy.parse(createdAt).fromNow()
                      : "",
                 
                  context),
              rowWidget(
                  ImageConstants.favoriteicon,
                  '${_dashBoardViewModel.currentFeed?.likeCount ?? ''} Like(s)',
                  context),
              rowWidget(ImageConstants.share, "Share", context),
              PopupMenuButton(
                  itemBuilder: (BuildContext context) => <PopupMenuEntry>[
                        PopupMenuItem(
                            child: Row(
                          children: [
                            InkWell(
                              onTap: () {
                                //Provider.of<ReportViewModel>(context).reportslist(context,_dashBoardViewModel.newsData.first.id??"");
                                reportPopUp(context);
                              },
                              child: Text(
                                "Reporter",
                                style: TextStyles.body4(
                                    color: AppColors.menutextcolor),
                              ),
                            ),
                          ],
                        )),
                        PopupMenuItem(
                            child: Row(
                          children: [
                            InkWell(
                              onTap: () {
                                dontrecomendedPopUp(context,
                                    "We won’t recommend you NEWS and Videos from this channel again");
                              },
                              child: Text(
                                "Don’t recommend",
                                style: TextStyles.body4(
                                    color: AppColors.menutextcolor),
                              ),
                            ),
                          ],
                        )),
                      ])
            ],
          ),
        ),
      ),
    );
  }

  Widget rowWidget(icon, String name, BuildContext context) {
    return Row(
      children: [
        Image.asset(icon,
            height: getSize(context).height * 0.04,
            width: getSize(context).width * 0.04),
        addHorizontal(5),
        Text(name,
            style: TextStyles.body1(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
