import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import '../../../core/enums.dart';
import '../../../view_model/profile_view_model.dart';
import '../../widget/camera_components.dart';

class ProfileCoverPicWidget extends StatelessWidget with BaseContextHelpers {
  const ProfileCoverPicWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final profileViewModel = Provider.of<ProfileViewModel>(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        InkWell(
          onTap:profileViewModel.readonly==true?(){}: () {
            profileViewModel.coverImgList.clear();
            _openBottomSheet(context, true, profileViewModel);
          },
          child: Container(
              margin: EdgeInsets.all(6),
              width: double.infinity,
              height: 140,
              decoration: BoxDecoration(
                // boxShadow: [
                //   BoxShadow(
                //     blurRadius: 0.1
                //   )
              //  ],
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.app_bgcolor),
                color: AppColors.profilecolor,
              ),
              child: profileViewModel.coverImgList.isEmpty
                  ? profileViewModel.coverPic != ''
                      ? ClipRRect(
                       
                        borderRadius: BorderRadius.circular(20),
                        child: CachedNetworkImage(
                            fit: BoxFit.cover,
                            imageUrl: profileViewModel.coverPic ?? "",
                            placeholder: (context, url) => Center(
                                    child: const  CupertinoActivityIndicator(
                                 // strokeWidth: 2,
                                  color: AppColors.app_primary_color,
                                )),
                            errorWidget: (context, url, error) => SizedBox()),
                      )
                      : Padding(
                          padding: const EdgeInsets.all(20),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Text(
                              StringConstants.setBackgroundImage.t(context),
                              style: TextStyles.caption2(
                                  color: AppColors.app_text_color
                                      .withOpacity(0.5)),
                            ),
                          ),
                        )
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(16.0),
                      child: Image.file(
                        File(profileViewModel.coverImgList.first.path),
                        fit: BoxFit.cover,
                        height: getSize(context).height * 0.30,
                        width: double.infinity,
                      ),
                    )
                    ),
        ),
        Positioned(
          bottom: -44,
          left: 1,
          right: 1,
          child: Center(
            child: Container(
              decoration: BoxDecoration(
                
                            shape: BoxShape.circle,
                            color: AppColors.app_bgcolor,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.border_color,
                                blurRadius: 2,
                              )
                            ]),
              child: CircleAvatar(
                
                  radius: 50,
                  backgroundColor: AppColors.app_bgcolor,
                  child: profileViewModel.imageFileList.isEmpty
                      ? InkWell(
                          onTap:profileViewModel.readonly==true?(){}: () {
                            profileViewModel.imageFileList.clear();
                            _openBottomSheet(context, false, profileViewModel);
                          },
                          child: profileViewModel.profilePic == ''
                              ? Image.asset(ImageConstants.camera)
                              : ClipOval(
                                  child: SizedBox(
                                    width: 100,
                                    height: 100,
                                    child: CachedNetworkImage(
                                      fit: BoxFit.cover,
                                      imageUrl: profileViewModel.profilePic ?? "",
                                      placeholder: (context, url) => Center(
                                          child: const  CupertinoActivityIndicator(
                                       // strokeWidth: 2,
                                        color: AppColors.app_primary_color,
                                      )),
                                      errorWidget: (context, url, error) =>
                                          new Image.asset(
                                        ImageConstants.camera,
                                      ),
                                    ),
                                  ),
                                ),
                        )
                      : InkWell(
                          onTap: () {
                            profileViewModel.imageFileList.clear();
                            _openBottomSheet(context, false, profileViewModel);
                          },
                          child: ClipOval(
                            child: Image.file(
                                File(profileViewModel.imageFileList.first.path),
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover),
                          ),                     
                        ),                  
                        ),
            ),
          ),
        ),
       /* Positioned(
            right: 16,
            bottom: 16,
            child: InkWell(
                onTap: () {
                  deleteImage(context);
                },
                child: Image.asset(ImageConstants.trashlogo))),*/
        addVertical(20),
      ],
    );
  }

  Future<void> _openBottomSheet(
      BuildContext context, bool isCoverImg, ProfileViewModel viewmodel) {
    return openBottomSheet(context,
        child: CameraBottomSheetDesign(
          cameraOnTap: () {
            Navigator.pop(context);
            viewmodel.selectImages(isCoverImg, source: SelectSource.camera);
          },
          galleryOnTap: () {
            Navigator.pop(context);
            viewmodel.selectImages(isCoverImg, source: SelectSource.gallery);
          },
        ));
  }
}
