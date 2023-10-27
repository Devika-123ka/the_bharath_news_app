import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../view_model/image_picker_viewmodel.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../core/api_mixin.dart';
import '../../../widget/button.dart';
import '../../../../view_model/create_feed_viewmodel.dart';

class NewFeed extends StatelessWidget with BaseContextHelpers {
  NewFeed({super.key});
  final ValueNotifier<int> selecteButtonNotifier = ValueNotifier<int>(1);
  @override
  Widget build(BuildContext context) {
    final viewmodel = Provider.of<CreateFeedViewModel>(context);
    final imageModel = Provider.of<ImageSelector>(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                width: double.infinity,
                height: getSize(context).height * 0.30,
                child: loadThumbnailBasedOnStatus(imageModel,viewmodel , context)
                /*Image.file(
                  File(imageModel.image!.path),
                  height: getSize(context).height * 0.30,
                  width: getSize(context).width * 0.8,
                  fit: BoxFit.cover,
                )*/),
            addVertical(30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                viewmodel.createFeedTitle.text,
                style: TextStyles.body2(
                    fontWeight: FontWeight.w500, color: AppColors.black),
              ),
            ),
            addVertical(20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                viewmodel.createFeedSubTitle.text,
                style: TextStyles.body2(
                    fontSize: 16,
                    color: AppColors.black.withOpacity(0.8),
                    fontWeight: FontWeight.w400),
              ),
            ),
            addVertical(10),
          ],
        ),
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
                        text: 'Edit',
                        btnTxtColor: value == 0
                            ? AppColors.white
                            : AppColors.app_primary_color,
                        primary: value == 0
                            ? AppColors.app_primary_color
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(30),
                        onPressed: () {
                          selecteButtonNotifier.value = 0;
                          Navigator.pushNamed(context, RouteList.feedStepThree);
                        },
                      ),
                      addHorizontal(5),
                      Button(
                        width: (getSize(context).width * 0.4),
                        buttonHeight: (getSize(context).height * 0.06),
                        fontSize: 16,
                        text: 'Submit',
                        btnTxtColor: value == 1
                            ? AppColors.white
                            : AppColors.app_primary_color,
                        primary: value == 1
                            ? AppColors.app_primary_color
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(30),
                        onPressed: () {
                          selecteButtonNotifier.value = 1;
                          viewmodel.addNews(context);
                       //Navigator.pushNamed(context, RouteList.postCreatedSuccessScreen);
                        },
                      ),
                    ],
                  );
                }),
          ),
        )
      ),
    );
  }
  loadThumbnailBasedOnStatus(
     ImageSelector imageModel ,CreateFeedViewModel viewmodel,BuildContext context) {
    switch (viewmodel.imagevalueNotifier.value) {
      case "Image":
        return Image.file(
                  File(imageModel.image!.path),
                  height: getSize(context).height * 0.30,
                  width: getSize(context).width * 0.8,
                  fit: BoxFit.cover,
                );
      case "Video":
        return  viewmodel.youtubeurl.text;
      default:
      return Container();
    }
  }
}
