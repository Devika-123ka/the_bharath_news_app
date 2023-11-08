import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../common/constants/string_constants.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../view_model/dash_board_viewmodel.dart';

class UserVoteComponent extends StatelessWidget with BaseContextHelpers {
  final String? postId;
  final String voteType;
  final int yesCount;
  final int maybeCount;
  final int noCount;
  const UserVoteComponent(
      {super.key,
      this.postId,
      required this.voteType,
      required this.yesCount,
      required this.maybeCount,
      required this.noCount});
  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return 
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  votebutton(
                    voteType == '' ? StringConstants.Yes.t(context) : '$yesCount',
                    ImageConstants.yes,
                    voteType == 'Yes' ? StringConstants.myVote.t(context) : '',
                    onTap: () {
                      voteType == ''
                          ? _dashBoardViewModel.addVotes('Yes', postId)
                          : null;
                    },
                  ),
                  votebutton(
                    voteType == '' ? StringConstants.Maybe.t(context) : '$maybeCount',
                    ImageConstants.maybe,
                    voteType == 'Maybe' ? StringConstants.myVote.t(context) : '',
                    onTap: () {
                      voteType == ''
                          ? _dashBoardViewModel.addVotes('Maybe', postId)
                          : null;
                    },
                  ),
                  votebutton(
                    voteType == '' ? StringConstants.No.t(context) : '$noCount',
                    ImageConstants.no,
                    voteType == 'No' ? StringConstants.myVote.t(context) : '',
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

  votebutton(String icontext, String icon, String myVote, {Function()? onTap}) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      enableFeedback: false,
      onTap: onTap,
      child: Column(
        children: [
          Text(icontext, style: TextStyles.body2(fontWeight: FontWeight.w500)),
          addVertical(2),
          SvgPicture.asset(
            icon,
          ),
          addVertical(2),
          myVote == '' ? SizedBox() : Text(myVote)
        ],
      ),
    );
  }
}
