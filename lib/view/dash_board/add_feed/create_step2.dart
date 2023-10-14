import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/route_constant.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../core/api_mixin.dart';
import '../../widget/appbar_widget.dart';
import '../../widget/bottom_navigation_bar_components.dart';
import '../../widget/drop_down_component.dart';
import '../../widget/text_field.dart';

class FeedStepTwo extends StatelessWidget with BaseContextHelpers {
  const FeedStepTwo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        appBar: AppBarWidget(
          title: StringConstants.createFeedOrPoll.t(context),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                addVertical(100),
                title(StringConstants.selectImageorVideo.t(context)),
                addVertical(7),
                CustomDropDown(
                    decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: AppColors.app_bgcolor)),
                    items: <String>[
                      StringConstants.image.t(context),
                      StringConstants.video.t(context),
                    ].map<DropdownMenuItem<String>>((String category) {
                      return DropdownMenuItem<String>(
                        value: category,
                        child: Text(
                          category,
                          style: TextStyle(fontSize: 14),
                        ),
                      );
                    }).toList(),
                    hintText: StringConstants.videowithThumbnail.t(context),
                    hintstyle: TextStyles.body2(
                        color: AppColors.sub_title_color.withOpacity(0.4),
                        fontSize: 14)),
                addVertical(15),
                Align(
                  alignment: Alignment.center,
                  child: Stack(children: [
                    Card(
                      color: AppColors.border_color.withOpacity(0.2),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                      elevation: 0,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 60, bottom: 20),
                        child: Align(
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                StringConstants.pngandjpeg.t(context),
                                style: TextStyles.body4(
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.border_color),
                              ),
                              addVertical(10),
                              Image.asset(ImageConstants.gallerylogo),
                              addVertical(6),
                              Text(
                                StringConstants.placeholderimage.t(context),
                                style: TextStyles.body4(
                                    fontSize: 10,
                                    color: AppColors.border_color),
                              ),
                              addVertical(20),
                              Text(
                                StringConstants.widthheight.t(context),
                                style: TextStyles.body4(
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.border_color),
                              ),
                              addVertical(12),
                              Text(
                                StringConstants.note.t(context),
                                style: TextStyles.caption2(
                                    color: AppColors.border_color,
                                    fontWeight: FontWeight.w500),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                        left: MediaQuery.of(context).size.width * 0.8,
                        bottom: MediaQuery.of(context).size.width * 0.06,
                        child: Image.asset(ImageConstants.trashlogo))
                  ]),
                ),
                addVertical(14),
                title(StringConstants.youtubeVideoLink.t(context)),
                addVertical(8),
                InputTextField(
                  isfilled: true,
                  fillcolor: AppColors.white,
                  keyboardType: TextInputType.url,
                  hintText: 'https://www.youtube.com/videolink',
                  contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  hintstyle: TextStyles.body2(
                      color: AppColors.sub_title_color.withOpacity(0.4)),
                  enableBorderColor: AppColors.white,
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationButton(
          text: StringConstants.next.t(context),
          onPressed: () {
            Navigator.pushNamed(context, RouteList.feedStepThree);
          },
          // onPressed: () {
          //   context.go(RouteList.feedStepThree);
          //  },
        ));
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
}
