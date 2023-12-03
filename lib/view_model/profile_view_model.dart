import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../common/constants/route_constant.dart';
import '../models/Entity/account_delete_entity.dart';
import '../common/constants/string_constants.dart';
import '../common/extenstions/string_extenstions.dart';
import '../core/enums.dart';
import '../models/Entity/get_profile_entity.dart';
import '../models/Entity/profile_entity.dart';
import '../utils/loaders.dart';
import '../utils/sucess_alert_dialog.dart';
import '../data/local_storage.dart';
import '../repository/profile_repository.dart';

class ProfileViewModel extends ChangeNotifier {
  final profileRepository = ProfileRepository();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phonenoController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  ValueNotifier<String?> genderNotifier = ValueNotifier(null);

  final ImagePicker imagePicker = ImagePicker();
  SelectSource initialSource = SelectSource.gallery;

  List<XFile> imageFileList = [];
  List<XFile> coverImgList = [];
  String? profilePic;
  String? coverPic;
  String? kyc;
  bool isFormProfile = false;
  bool readonly=true;
  ProfileViewModel() {
    getProfileDetails();
  }
  void togglereadonly() {
   readonly = !readonly;
    notifyListeners();
  }

  Future<void> selectImages(
    bool isCoverImg, {
    SelectSource? source,
  }) async {
    try {
      final XFile? selectedImages = await imagePicker.pickImage(
          source: initialSource == source
              ? ImageSource.gallery
              : ImageSource.camera);
      if (selectedImages != null) {
        isCoverImg
            ? coverImgList.add(selectedImages)
            : imageFileList.add(selectedImages);

        notifyListeners();
        cropFile(File(selectedImages.path));
      } else {}
    } catch (e) {}
  }

  Future uploadProfilePic(BuildContext context) async {
    Loaders.circularShowLoader(context);
    final result = await Future.wait(
        imageFileList.map((e) => profileRepository.fileUpload(File(e.path))));
    profilePic = result.first.fileUrl ?? '';
    coverImgList.isEmpty ? profileUpdate(context) : coverImg(context);
    Loaders.circularHideLoader(context);
    notifyListeners();
  }

  Future coverImg(BuildContext context) async {
    Loaders.circularShowLoader(context);
    final result = await Future.wait(
        coverImgList.map((e) => profileRepository.fileUpload(File(e.path))));
    coverPic = result.first.fileUrl ?? '';
    profileUpdate(context);
    Loaders.circularHideLoader(context);
    notifyListeners();
  }

  Future<void> profileUpdate(BuildContext context) async {
    final userId = await LocalStorage.getUserId();
    Loaders.circularShowLoader(context);
    final result = await profileRepository.profile(ProfileEntity(
      id: userId,
      displayName: nameController.text,
      gender: genderNotifier.value,
      dateOfBirth: dateOfBirthController.text,
      email: emailController.text,
      profileImage: profilePic,
      coverImage: coverPic,
    ));

    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      getProfileDetails();

      sucessAlertPopUp(context,
          title: StringConstants.profileUpdatedSuccessfully.t(context),
          subtitle: StringConstants.youCanEditAnytimeIfYouNeed.t(context),
          isBackAction: false);
      readonly = true;
    }
    notifyListeners();
  }

  Future<void> getProfileDetails() async {
    final userId = await LocalStorage.getUserId();

    final result =
        await profileRepository.getProfile(GetProfileEntity(id: userId));

    if (result.status == 200) {
      emailController.text = result.response?.email ?? "";
      nameController.text = result.response?.displayName ?? "";
      phonenoController.text = result.response?.phoneNumber ?? "";
      dateOfBirthController.text = result.response?.dateOfBirth ?? "";
      result.response?.gender == ""
          ? null
          : genderNotifier.value = result.response?.gender ?? '';
      profilePic = result.response?.profileImage ?? '';
      coverPic = result.response?.coverImage ?? '';
      kyc = result.response?.kycStatus ?? '';
    }
    notifyListeners();
  }

  cropFile(File fileimg) async {
    if (fileimg != null) {
      final cropimg = await ImageCropper().cropImage(sourcePath: fileimg.path);
      [
        CropAspectRatioPreset.square,
        CropAspectRatioPreset.ratio3x2,
        CropAspectRatioPreset.original,
        CropAspectRatioPreset.ratio4x3,
        CropAspectRatioPreset.ratio16x9
      ];
      [
        AndroidUiSettings(
            toolbarTitle: 'Cropper',
            toolbarColor: Colors.deepOrange,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false),
        IOSUiSettings(
          title: 'Cropper',
        ),
      ];
      if (cropimg != null) {
        final croppedFile = File(cropimg.path);
        print("CropImg........${cropimg.path}");
        print("file......................$fileimg");
      } else {
        print("jjjdjldjfdvvsdkdjisdjidjikj");
        notifyListeners();
      }
      notifyListeners();
    }
  }

  Future<void> accountDelete(BuildContext context) async {
    final userId = await LocalStorage.getUserId();
    Loaders.circularShowLoader(context);
    final result =
        await profileRepository.accountDelete(AccountDeleteEntity(id: userId));
    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      Navigator.pushNamed(context, RouteList.accountDeletePopScreen);
    }
    notifyListeners();
  }
}
