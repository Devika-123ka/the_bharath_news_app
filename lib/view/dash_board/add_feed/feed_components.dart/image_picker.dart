import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../widget/camera_components.dart';
import '../../../../view_model/create_feed_viewmodel.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../core/api_mixin.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../core/enums.dart';

class NewFeedThumbnail extends StatelessWidget with BaseContextHelpers {
  final Function()? onTap;
  const NewFeedThumbnail({super.key, this.onTap});
  
  @override
  Widget build(BuildContext context) {
    final feedImageViewModel = Provider.of<CreateFeedViewModel>(context);
    return Align(
      alignment: Alignment.center,
      child: Stack(children: [
        InkWell(
          onTap: onTap ??
              () {
                feedImageViewModel.feedImageList.clear();
                _openBottomSheets(context, feedImageViewModel);
              },
          child: Card(
              color: AppColors.border_color.withOpacity(0.2),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              elevation: 0,
              child: feedImageViewModel.feedImageList.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(top: 60, bottom: 20),
                      child: Align(
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(children: [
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
                            ])
                          ],
                        ),
                      ),
                    )
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.file(
                        File(feedImageViewModel.feedImageList.first.path),
                        height: getSize(context).height * 0.3,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    )),
        ),
        /*  Positioned(
            left: MediaQuery.of(context).size.width * 0.8,
            bottom: MediaQuery.of(context).size.width * 0.06,
            child: InkWell(
                onTap: () {
                  
                },
                child: Image.asset(ImageConstants.trashlogo)))*/
      ]),
    );
  }

  Future<void> _openBottomSheets(
      BuildContext context, CreateFeedViewModel viewmodel) {
    return openBottomSheet(context,
        child: CameraBottomSheetDesign(
          cameraOnTap: () {
            Navigator.pop(context);
            viewmodel.selectFeedImages(source: SelectSource.camera);
          },
          galleryOnTap: () {
            Navigator.pop(context);
            viewmodel.selectFeedImages(source: SelectSource.gallery);
          },
        ));
  }
}
