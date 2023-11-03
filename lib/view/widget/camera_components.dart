import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';


Future openBottomSheet(BuildContext context,{required Widget child}) {
  return showModalBottomSheet(
    context: context,
    builder:(context) => child,
  );
}


class CameraBottomSheetDesign extends StatelessWidget with BaseContextHelpers {
  final void Function()? galleryOnTap;
  final void Function()? cameraOnTap;

  const CameraBottomSheetDesign(
      {super.key, this.galleryOnTap, this.cameraOnTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: getSize(context).height * 0.4,
      color: AppColors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                StringConstants.pleaseSelectAnOptionFromBelowToGetTheImage.t(context),
                style: TextStyles.subtitle(),
                textAlign: TextAlign.center,
              ),
              addVertical(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                      onPressed: cameraOnTap,
                      icon: CircleAvatar(child: Icon(Icons.photo_camera))),
                  addHorizontal(50),
                  IconButton(
                      onPressed: galleryOnTap,
                      icon: CircleAvatar(
                          foregroundColor: AppColors.white,
                          child: Image.asset(
                            ImageConstants.gallerylogo,
                            width: 20,
                            height: 20,
                          )))
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    StringConstants.camera.t(context),
                    style: TextStyles.body1(),
                  ),
                  addHorizontal(50),
                  Text(
                    StringConstants.gallery.t(context),
                    style: TextStyles.body1(),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

  