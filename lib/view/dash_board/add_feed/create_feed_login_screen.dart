import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../view_model/create_feed_viewmodel.dart';
import '../../../view_model/kyc_detail_update_viewmodel.dart';
import '../../../common/constants/route_constant.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import '../../widget/button.dart';

class CreatingFeedScreen extends StatelessWidget with BaseContextHelpers {
  const CreatingFeedScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final kycdetailupdate = Provider.of<KycDetailsUpdate>(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.app_primary_color,
        body: Stack(children: [
          kycdetailupdate.kycstatus == 'Not interested'
              ? Positioned(
                  left: 16,
                  top: 10,
                  child: InkWell(
                    onTap: () => Navigator.pop(context),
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
          Align(
            alignment: Alignment.center,
            child: Column(
              children: [
                Spacer(),
                Image.asset(
                  ImageConstants.logo,
                  width: getSize(context).width * 0.5,
                ),
                addVertical(12),
                Text(
                  StringConstants.createFeedCaption.t(context),
                  style: TextStyles.body4(color: AppColors.app_bgcolor),
                  textAlign: TextAlign.center,
                ),
                SvgPicture.asset(ImageConstants.createSvg),
                addVertical(20),
                Button(
                  text: StringConstants.joinNow.t(context),
                  primary: AppColors.app_secondary_color,
                  width: (getSize(context).width * 0.6 + 20),
                  onPressed: () {
                   kycdetailupdate.isnotintrested=true;
                    Navigator.pushNamed(context, RouteList.kycScreen);
                  },
                ),
                addVertical(10),
                Button(
                  text: StringConstants.notInterested.t(context),
                  bordercolor: AppColors.white,
                  primary: AppColors.app_primary_color,
                  width: (getSize(context).width * 0.6 + 20),
                  onPressed: () {
                   kycdetailupdate.togglenotinterested();
                    kycdetailupdate.addallKycDetails(context);
                     Provider.of<KycDetailsUpdate>(context,
                                    listen: false)
                                .isnewsChangepreference = true;
                            Provider.of<CreateFeedViewModel>(context,
                                    listen: false)
                                .getAllPreferencesdata();
                  },
                ),
                addVertical(14),
                Text(
                 StringConstants.readMore.t(context),
                  style: TextStyles.body4(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.underline,
                      color: AppColors.white,
                      decorationColor: AppColors.white),
                ),
                addVertical(12),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
