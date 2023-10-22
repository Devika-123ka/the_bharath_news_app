import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../common/constants/constantdata.dart';
import '../../../../view_model/create_feed_viewmodel.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../view_model/image_picker_viewmodel.dart';
import '../../../widget/button.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../core/api_mixin.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/drop_down_component.dart';
import '../../../widget/text_field.dart';

class FeedStepTwo extends StatelessWidget with BaseContextHelpers {
  const FeedStepTwo({super.key});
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
    final ValueNotifier<int> selecteButtonNotifier = ValueNotifier<int>(0);
    final addStatesViewmodel = Provider.of<CreateFeedViewModel>(context);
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
                        'Step 1'),
                    stepper(
                        AppColors.white,
                        AppColors.app_primary_color,
                        AppColors.app_primary_color,
                        '2',
                        AppColors.app_primary_color,
                        'Step 2'),
                    stepper(
                        AppColors.border_color.withOpacity(0.3),
                        AppColors.circular_avatar_color,
                        AppColors.border_color.withOpacity(0.3),
                        '3',
                        AppColors.circular_avatar_color,
                        'Step 3'),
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
                    valueListenable: addStatesViewmodel.imagevalueNotifier,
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
                            addStatesViewmodel.imagevalueNotifier.value =
                                v as String?;
                          },
                        )),
                addVertical(15),
                Align(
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
                addVertical(14),
              ],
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
                      text: 'Back',
                      btnTxtColor: value == 0
                          ? AppColors.white
                          : AppColors.app_primary_color,
                      primary: value == 0
                          ? AppColors.app_primary_color
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(30),
                      onPressed: () {
                        selecteButtonNotifier.value = 0;
                        Navigator.pop(context);
                      },
                    ),
                    addHorizontal(5),
                    Button(
                      width: (getSize(context).width * 0.4),
                      buttonHeight: (getSize(context).height * 0.06),
                      fontSize: 16,
                      text: 'Next',
                      btnTxtColor: value == 1
                          ? AppColors.white
                          : AppColors.app_primary_color,
                      primary: value == 1
                          ? AppColors.app_primary_color
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(30),
                      onPressed: () {
                        selecteButtonNotifier.value = 1;
                        Navigator.pushNamed(context, RouteList.feedStepThree);
                      },
                    ),
                  ],
                );
              }),
        ),
      ),
    );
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
