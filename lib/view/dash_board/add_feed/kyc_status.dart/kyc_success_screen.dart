import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view/widget/button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../core/api_mixin.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../../view_model/kyc_detail_update_viewmodel.dart';

class KycSuccessScreen extends StatelessWidget with BaseContextHelpers {
  const KycSuccessScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _kycDetailsVm = Provider.of<KycDetailsUpdate>(context);
    return Scaffold(
      backgroundColor: AppColors.black.withOpacity(0.5),
      body: Center(
        child: Align(
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Card(
              elevation: 0,
              color: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusDirectional.circular(20),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    addVertical(20),
                    SvgPicture.asset(
                      ImageConstants.kycSuccessful,
                      height: getSize(context).height * 0.09,
                      width: getSize(context).width * 0.09,
                    ),
                    addVertical(15),
                    Text(
                      'KYC Verified Successfully',
                      style: TextStyles.body1(
                          fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    Text(
                      'Your Aadhaar card verify, Now your\n journalist profile is active now you\n can start posting the NEWS and Poll.',
                      style: TextStyles.body2(
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                          color: AppColors.sub_title_color),
                      textAlign: TextAlign.center,
                    ),
                    addVertical(10),
                    Button(
                        text: 'Proceed', width: getSize(context).width * 0.4,
                        onPressed: () {
                          _kycDetailsVm.kycRoleTypeUpdate(context);
                        },),
                    addVertical(15),
                    RichText(
                      text: TextSpan(
                        text: 'Need help? Email: ',
                        style: TextStyles.body4(
                            color: AppColors.app_text_color.withOpacity(0.9)),
                        children: <TextSpan>[
                          TextSpan(
                            text: "help@thebharatnews.in",
                            style: TextStyles.body4(
                                fontSize: 12,
                                color: AppColors.app_primary_color),
                          ),
                        ],
                      ),
                    ),
                    addVertical(10)
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
