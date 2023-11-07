import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';

import '../../core/api_mixin.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../view_model/dash_board_viewmodel.dart';

class UserVoteComponent extends StatelessWidget with BaseContextHelpers {
  final String? postId;
  final String voteType;
  const UserVoteComponent({super.key, this.postId, required this.voteType});
  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            boxShadow: [
              BoxShadow(
                blurRadius: 1,
                color: AppColors.border_color.withOpacity(0.1),
              )
            ]),
        child: Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(15))),
            color: AppColors.white,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  votebutton(
                    StringConstants.Yes.t(context),
                    ImageConstants.yes,
                    onTap: () {
                      voteType == ''
                          ? _dashBoardViewModel.addVotes('Yes', postId)
                          : null;
                    },
                  ),
                  votebutton(
                    StringConstants.Maybe.t(context),
                    ImageConstants.maybe,
                    onTap: () {
                      voteType == ''
                          ? _dashBoardViewModel.addVotes('Maybe', postId)
                          : null;
                    },
                  ),
                  votebutton(
                    StringConstants.No.t(context),
                    ImageConstants.no,
                    onTap: () {
                      voteType == ''
                          ? _dashBoardViewModel.addVotes('No', postId)
                          : null;
                    },
                  )
                ],
              ),
            )),
      ),
    );
  }

  votebutton(String icontext, String icon, {Function()? onTap}) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      enableFeedback: false,
      onTap: onTap,
      child: Column(
        children: [
          Text(icontext, style: TextStyles.body2(fontWeight: FontWeight.w500)),
          addVertical(10),
          SvgPicture.asset(
            icon,
          ),
        ],
      ),
    );
  }
}
