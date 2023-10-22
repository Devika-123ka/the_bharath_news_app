import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:the_bharat_news_app/common/constants/route_constant.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';

import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import '../../widget/button.dart';

class CreatingFeedLoginScreen extends StatelessWidget with BaseContextHelpers {
  const CreatingFeedLoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.app_primary_color,
        body: Align(
          alignment: Alignment.center,
          child: Column(
            children: [
              Spacer(),
              Image.asset(ImageConstants.createfeedlogo),
              addVertical(10),
              Text(
                StringConstants.createFeedCaption.t(context),
                style: TextStyles.body4(color: AppColors.app_bgcolor),
                textAlign: TextAlign.center,
              ),
              SvgPicture.asset(ImageConstants.createSvg),
              Spacer(),
             Text('Coming Soon',style: TextStyles.subtitle(color: AppColors.white),),
             addVertical(50),
             /* Button(
                text: StringConstants.joinNow.t(context),
                primary: AppColors.app_secondary_color,
                width: (getSize(context).width * 0.6 + 20),
                onPressed: () {
                  Navigator.pushNamed(context, RouteList.kycScreen);
                },
              ),*/
             // addVertical(12),
            ],
          ),
        ),
      ),
    );
  }
}
