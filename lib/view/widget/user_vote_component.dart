import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';

class UserVoteComponent extends StatelessWidget with BaseContextHelpers {
  const UserVoteComponent({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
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
                elevation: 1,
                color: AppColors.white,
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 30, right: 30, top: 14, bottom: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      votebutton(
                        "Yes!",
                        ImageConstants.yesvotelogo,
                        context,
                      ),
                      votebutton(
                          "Maybe!", ImageConstants.maybevotelogo, context),
                      votebutton("No!", ImageConstants.dislikeloge, context)
                    ],
                  ),
                )),
          ),
        ),
      ],
    );
  }

  votebutton(String icontext, String icon, BuildContext context) {
    return Column(
      children: [
        Text(icontext, style: TextStyles.body2(fontWeight: FontWeight.w500)),
        Image.asset(
          icon,
          width: getSize(context).width * 0.06,
          height: getSize(context).height * 0.06,
        )
      ],
    );
  }
}
