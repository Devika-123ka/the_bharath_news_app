import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../view_model/image_picker_viewmodel.dart';

class NewFeedThumbnail extends StatelessWidget with BaseContextHelpers{
  const NewFeedThumbnail({super.key});
   Future<void> _pickImage(BuildContext context, ImageSource source) async {
    final imagePicker = ImagePicker();
    final XFile? image = await imagePicker.pickImage(source: source);

    if (image != null) {
      Provider.of<ImageSelector>(context, listen: false).setImage(image);
      Navigator.of(context).pop();
    }
  }

  Future<void> _deleteImage(BuildContext context) async {
    final imageModel = Provider.of<ImageSelector>(context, listen: false);

    if (imageModel.image != null) {
      return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Confirm Delete"),
            content:
                Text("Are you sure you want to delete the selected image?"),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  imageModel.deleteImage();
                  Navigator.of(context).pop();
                },
                child: Text("Delete"),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
  return Align(
                  alignment: Alignment.center,
                  child: Stack(children: [
                    InkWell(
                      onTap: () {
                        final imageModel =
                            Provider.of<ImageSelector>(context, listen: false);

                        if (imageModel.image == null) {
                          showModalBottomSheet(
                            context: context,
                            builder: (context) {
                              return Container(
                                height: getSize(context).height * 0.3,
                                color: AppColors.white,
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Please select an option from below to get the image',
                                          style: TextStyles.subtitle(),
                                          textAlign: TextAlign.center,
                                        ),
                                        addVertical(20),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            IconButton(
                                                onPressed: () {
                                                  _pickImage(context,
                                                      ImageSource.camera);
                                                },
                                                icon: CircleAvatar(
                                                    child: Icon(
                                                        Icons.photo_camera))),
                                            addHorizontal(50),
                                            IconButton(
                                                onPressed: () {
                                                  _pickImage(context,
                                                      ImageSource.gallery);
                                                },
                                                icon: CircleAvatar(
                                                    foregroundColor:
                                                        AppColors.white,
                                                    child: Image.asset(
                                                      ImageConstants
                                                          .gallerylogo,
                                                      width: 20,
                                                      height: 20,
                                                    )))
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Camera',
                                              style: TextStyles.body1(),
                                            ),
                                            addHorizontal(50),
                                            Text(
                                              'Gallery',
                                              style: TextStyles.body1(),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        }
                      },
                      child: Card(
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
                                Consumer<ImageSelector>(
                                  builder: (context, imageModel, child) {
                                    final selectedImage = imageModel.image;
                                    if (selectedImage != null) {
                                      return Image.file(
                                        File(selectedImage.path),
                                        fit: BoxFit.cover,
                                        height: getSize(context).height * 0.30,
                                        width: double.infinity,
                                      );
                                    } else {
                                      return Column(children: [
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
                                          StringConstants.placeholderimage
                                              .t(context),
                                          style: TextStyles.body4(
                                              fontSize: 10,
                                              color: AppColors.border_color),
                                        ),
                                        addVertical(20),
                                        Text(
                                          StringConstants.widthheight
                                              .t(context),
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
                                      ]);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                        left: MediaQuery.of(context).size.width * 0.8,
                        bottom: MediaQuery.of(context).size.width * 0.06,
                        child: InkWell(
                            onTap: () {
                              _deleteImage(context);
                            },
                            child: Image.asset(ImageConstants.trashlogo)))
                  ]),
                );
  }
}