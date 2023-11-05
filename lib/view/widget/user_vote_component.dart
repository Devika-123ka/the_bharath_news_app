import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';

class UserVoteComponent extends StatelessWidget with BaseContextHelpers {
  const UserVoteComponent({super.key});
  @override
  Widget build(BuildContext context) {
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
            // shadowColor: AppColors.white,
            // surfaceTintColor: AppColors.white,
            // elevation: 1,
            color: AppColors.white,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  votebutton(
                    "Yes!",
                    ImageConstants.yes,
                    context,
                  ),
                  votebutton("Maybe!", ImageConstants.maybe, context),
                  votebutton("No!", ImageConstants.no, context)
                ],
              ),
            )),
      ),
    );
  }

  votebutton(String icontext, String icon, BuildContext context) {
    return Column(
      children: [
        Text(icontext, style: TextStyles.body2(fontWeight: FontWeight.w500)),
        addHorizontal(10),
        SvgPicture.asset(
          icon,
        )
      ],
    );
  }
}
