import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';
import '../../view_model/dash_board_viewmodel.dart';

class VoteComponent extends StatelessWidget with BaseContextHelpers {
  final Function()? onTap;
  const VoteComponent({super.key, this.onTap});
  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return Padding(
      padding: const EdgeInsets.all(15),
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
          shadowColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          color: AppColors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      StringConstants.voiceOfBharathPoll.t(context),
                      style: TextStyles.body2(
                          fontWeight: FontWeight.w500, color: AppColors.blue),
                    ),
                    addVertical(8),
                    Text(
                      StringConstants.participateInThispolltomakeyourvoiceknown.t(context),
                      style: TextStyles.body4(),
                    )
                  ],
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 1,
                            color: AppColors.border_color.withOpacity(0.5),
                          )
                        ]),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      enableFeedback: false,
                      onTap: onTap ??
                          () {
                            _dashBoardViewModel.voteNowUpdate(true);
                            Provider.of<DashBoardViewModel>(context,
                                listen: false);
                            print(
                                'vote value  ${_dashBoardViewModel.isVoteNow}');
                          },
                      child: CircleAvatar(
                        backgroundColor: AppColors.white,
                        radius: 42,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Vote Now',
                              style:
                                  TextStyles.body4(fontWeight: FontWeight.w500),
                            ),
                            addVertical(6),
                            SvgPicture.asset(
                              ImageConstants.yes,
                              color: AppColors.app_text_color,
                              fit: BoxFit.fitWidth,
                              height: getSize(context).height * 0.03,
                              width: getSize(context).height * 0.03,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
