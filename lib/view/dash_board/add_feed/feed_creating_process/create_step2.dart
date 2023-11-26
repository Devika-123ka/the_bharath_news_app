import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../utils/sucess_alert_dialog.dart';
import '../feed_components.dart/image_picker.dart';
import '../feed_components.dart/video_picker.dart';
import '../../../../common/constants/constantdata.dart';
import '../../../../view_model/create_feed_viewmodel.dart';
import '../../../widget/button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../core/api_mixin.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/drop_down_component.dart';

class FeedStepTwo extends StatelessWidget with BaseContextHelpers {
   FeedStepTwo({super.key});
   final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final ValueNotifier<int> selecteButtonNotifier = ValueNotifier<int>(0);
    final createFeedViewmodel = Provider.of<CreateFeedViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.createFeedOrPoll.t(context),
        onTap: () {
          Navigator.pushNamed(context, RouteList.feedStepOne);
        },
      ),
      body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  addVertical(15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      stepper(
                          AppColors.white,
                          AppColors.app_primary_color,
                          AppColors.app_primary_color,
                          '1',
                          AppColors.app_primary_color,
                          StringConstants.stepOne.t(context)),
                      stepper(
                          AppColors.white,
                          AppColors.app_primary_color,
                          AppColors.app_primary_color,
                          '2',
                          AppColors.app_primary_color,
                          StringConstants.stepTwo.t(context)),
                      stepper(
                          AppColors.border_color.withOpacity(0.3),
                          AppColors.circular_avatar_color,
                          AppColors.border_color.withOpacity(0.3),
                          '3',
                          AppColors.circular_avatar_color,
                          StringConstants.stepThree.t(context)),
                    ],
                  ),
                  addVertical(15),
                  LinearProgressIndicator(
                    minHeight: getSize(context).height * 0.003,
                    borderRadius: BorderRadius.circular(100),
                    backgroundColor: AppColors.profilecolor,
                    value: 0.7,
                    valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.app_primary_color),
                  ),
                  addVertical(20),
                  title(StringConstants.selectImageorVideo.t(context)),
                  addVertical(7),
                  ValueListenableBuilder(
                      valueListenable: createFeedViewmodel.contentTypeNotifier,
                      builder: (context, value, child) => CustomDropDown(
                            value: value,
                            items: constantData.thumbnailtype
                                .map((e) => DropdownMenuItem<String>(
                                      child: Text(e),
                                      value: e,
                                    ))
                                .toList(),
                            hintText:
                                StringConstants.videowithThumbnail.t(context),
                            hintstyle: TextStyles.body2(
                                color: AppColors.app_text_color, fontSize: 14),
                            onChanged: (v) {
                              createFeedViewmodel.contentTypeNotifier.value =
                                  v as String?;
                            },
                          )),
                  addVertical(15),
                  ValueListenableBuilder(
                      valueListenable: createFeedViewmodel.contentTypeNotifier,
                      builder: (context, value, child) {
                       // return selectimg(createFeedViewmodel,context);
                        return selectImageType(context, createFeedViewmodel);
                      }),
                  addVertical(14),
                ],
              ),
            ),
          )),
      bottomNavigationBar: Container(
        width: double.infinity,
        decoration: BoxDecoration(
            color: AppColors.white, boxShadow: [BoxShadow(blurRadius: 6)]),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 26),
          child: ValueListenableBuilder(
              valueListenable: selecteButtonNotifier,
              builder: (context, value, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Button(
                      width: (getSize(context).width * 0.4),
                      buttonHeight: (getSize(context).height * 0.06),
                      text: StringConstants.back.t(context),
                      btnTxtColor: value == 0
                          ? AppColors.white
                          : AppColors.app_primary_color,
                      primary: value == 0
                          ? AppColors.app_primary_color
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(30),
                      onPressed: () {
                        selecteButtonNotifier.value = 0;
                        Navigator.pushNamed(context, RouteList.feedStepOne);
                      },
                    ),
                    addHorizontal(5),
                    Button(
                      width: (getSize(context).width * 0.4),
                      buttonHeight: (getSize(context).height * 0.06),
                      fontSize: 16,
                      text: StringConstants.next.t(context),
                      btnTxtColor: value == 1
                          ? AppColors.white
                          : AppColors.app_primary_color,
                      primary: value == 1
                          ? AppColors.app_primary_color
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(30),
                      onPressed: () {
                        selecteButtonNotifier.value = 1;
                       if (createFeedViewmodel.contentTypeNotifier.value=='Video'){
                        if(_formKey.currentState!.validate()){
                           Navigator.pushNamed(context, RouteList.feedStepThree) ;
                        }                      
                       }        
                       if (createFeedViewmodel.contentTypeNotifier.value=='Image'){
                        if( createFeedViewmodel.feedImageList.isEmpty){
                           showSnackBarMessage(context,
                             StringConstants.Pleaseselectthumbnail.t(context)) ;
                        }else{
                          createFeedViewmodel.uploadFeedImg(context);
                        }
                       }               
                      },
                    ),
                  ],
                );
              }),
        ),
      ),
    );
  }

  // selectimg(CreateFeedViewModel addStatesViewmodel, BuildContext context) {
  //   if (addStatesViewmodel.contentTypeNotifier.value == "Image") {
       
  //    return Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           NewFeedThumbnail(),
  //         ],
  //       );
  //    // NewFeedThumbnail();
  //   } else {
  //    return InputTextField();
  //     // FeedVideo(
  //     //   linktitle: StringConstants.youtubeVideoLink.t(context),
  //     // );
  //   }
  // }

  selectImageType(
      BuildContext context, CreateFeedViewModel addStatesViewmodel) {
    switch (addStatesViewmodel.contentTypeNotifier.value) {
      case 'Image':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NewFeedThumbnail(),
            // addVertical(14),
            // FeedVideo(
            //   linktitle: StringConstants.link.t(context),
            // ),
          ],
        );
      case 'Video':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // NewFeedThumbnail(),
            // addVertical(14),
            FeedVideo(
              linktitle: StringConstants.youtubeVideoLink.t(context),
            ),
          ],
        );

      default:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NewFeedThumbnail(
              onTap: () {},
            ),
            addVertical(14),
            // FeedVideo(
            //   readOnly: true,
            //   linktitle: StringConstants.youtubeVideoLink.t(context),
            // ),
          ],
        );
    }
  }

  Widget title(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(
        text,
        style: TextStyles.body4(),
      ),
    );
  }

  Widget stepper(
      Color? insidebackgroundcolor,
      Color? numbercolor,
      Color? bordercolor,
      String stepnumber,
      Color? textcolor,
      String stepnumbertext) {
    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: bordercolor ?? AppColors.white,
          child: CircleAvatar(
            radius: 12,
            backgroundColor:
                insidebackgroundcolor ?? AppColors.app_primary_color,
            child: Text(
              stepnumber,
              style: TextStyles.body4(
                  fontWeight: FontWeight.w500,
                  color: textcolor ?? AppColors.app_primary_color),
            ),
          ),
        ),
        addHorizontal(10),
        Text(
          stepnumbertext,
          style: TextStyles.caption2(
              fontWeight: FontWeight.w500,
              color: textcolor ?? AppColors.app_primary_color),
        )
      ],
    );
  }
}
