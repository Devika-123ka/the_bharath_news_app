import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../core/api_mixin.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../view_model/image_picker_viewmodel.dart';

Future profileImageSelection(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    builder: (context) {
      return CameraBottomSheetDesign(cameraOnTap: () {
        _pickdpImage(context, ImageSource.camera);
      }, galleryOnTap: () {
        _pickdpImage(context, ImageSource.gallery);
      });
    },
  );
}

Future coverImageSelection(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    builder: (context) {
      return CameraBottomSheetDesign(cameraOnTap: () {
        _pickedImage(context, ImageSource.camera);
      }, galleryOnTap: () {
        _pickedImage(context, ImageSource.gallery);
      });
    },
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
      height: getSize(context).height * 0.3,
      color: AppColors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Please select an option from below to get the image',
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
  }
}

Future<void> _pickdpImage(BuildContext context, ImageSource source) async {
  final imagePicked = ImagePicker();
  final XFile? image = await imagePicked.pickImage(source: source);

  if (image != null) {
    Provider.of<ImagedpSelector>(context, listen: false).setImage(image);
    Navigator.of(context).pop();
  }
}

Future<void> _pickedImage(BuildContext context, ImageSource source) async {
  final imagePickerr = ImagePicker();
  final XFile? image = await imagePickerr.pickImage(source: source);

  if (image != null) {
    Provider.of<ImageprofileSelector>(context, listen: false).setImage(image);
    Navigator.of(context).pop();
  }
}

  Future<void> deleteImage(BuildContext context) async {
    final imageSelectedModel =
        Provider.of<ImageprofileSelector>(context, listen: false);

    if (imageSelectedModel.image != null) {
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
                  imageSelectedModel.deleteImage();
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