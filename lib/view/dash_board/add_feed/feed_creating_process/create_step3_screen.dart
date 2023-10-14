import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../core/api_mixin.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/button.dart';
import '../../../widget/text_field.dart';


class FeedStepThree extends StatelessWidget with BaseContextHelpers{
  const FeedStepThree({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(title:StringConstants.createFeedOrPoll.t(context),
      onTap: (){
          Navigator.pop(context, RouteList.feedStepTwo);
      },),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              addVertical(80),
              title(StringConstants.contentFeedOrPoll.t(context)),
              addVertical(8),
              Stack(
                children:[ InputTextField(
                                isfilled: true,
                                 fillcolor: AppColors.white,
                                    keyboardType: TextInputType.emailAddress,
                                    hintText:StringConstants.enterYourFeedTilte.t(context),
                                    maxLines: 5,
                                    contentPadding: EdgeInsets.all(20),
                                    hintstyle: TextStyles.body2(
                                        color: AppColors.sub_title_color.withOpacity(0.4)),
                                    
                                    enableBorderColor: AppColors.white,
                                  ),
                                  Positioned(
                                    left:MediaQuery.of(context).size.width*0.68,
                                   bottom: MediaQuery.of(context).size.width*0.04,
                                    child: Text(StringConstants.twentywords.t(context)))
                                  ]
              ), 
              addVertical(20),
              title(StringConstants.feedContentNewsOrPost.t(context)),
              addVertical(8),
               Stack(
                children:[ InputTextField(
                                isfilled: true,
                                 fillcolor: AppColors.white,
                                    keyboardType: TextInputType.emailAddress,
                                    hintText:StringConstants.enterYourFeedContentHere.t(context),
                                    maxLines: 9,
                                    contentPadding: EdgeInsets.all(20),
                                    hintstyle: TextStyles.body2(
                                        color: AppColors.sub_title_color.withOpacity(0.4)),
                                    
                                    enableBorderColor: AppColors.white,
                                  ),
                                  addVertical(14),
                                  Positioned(
                                    left:MediaQuery.of(context).size.width*0.68,
                                   bottom: MediaQuery.of(context).size.width*0.04,
                                    child: Text(StringConstants.sixtyWords.t(context)))
                                  ]
              ), 
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [BoxShadow(blurRadius: 6)]
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 26),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Button(text: StringConstants.save.t(context),width: getSize(context).width*0.4,
            onPressed: (){},),
            addHorizontal(10),
            Button(text: StringConstants.preview.t(context),
            onPressed: (){},
           width: getSize(context).width*0.4,
            style: TextStyles.body1(
              fontSize: 18,color: AppColors.app_primary_color)
              ,primary: AppColors.white,)
          ],
        ),
      ),
      ),
    );
  }
  Widget title(String text){
     return Padding(
       padding: const EdgeInsets.only(left: 10),
       child: Text(text,style: TextStyles.body4(),),
     );
  }
}