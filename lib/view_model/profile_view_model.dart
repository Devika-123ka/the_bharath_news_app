import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:the_bharat_news_app/utils/app_localization.dart';
import 'package:the_bharat_news_app/view/select_languages/select_languages.dart';
import 'dash_board_viewmodel.dart';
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
  final dashboardviewmodel = DashBoardViewModel();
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
  bool readonly = true;
  ProfileViewModel() {
    getProfileDetails();
    getSelectedLanguage();
  }

  getSelectedLanguage() async {
    final selectedLag = await LocalStorageClass.getLanguage();
    if (selectedLag == "en") {
      selectLanguageNotifier.value = 0;
      AppLocalizations.delegate.load(Locale('en'));
    } else {
      selectLanguageNotifier.value = 1;
      AppLocalizations.delegate.load(Locale('te'));
    }
    await LocalStorageClass.setLanguage(selectedLag);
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
        final cropImage = await cropFile(File(selectedImages.path));
        isCoverImg
            ? coverImgList.add(cropImage!)
            : imageFileList.add(cropImage!);
        notifyListeners();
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
    final userId = await LocalStorageClass.getUserId();
    Loaders.circularShowLoader(context);
    final result = await profileRepository.profile(ProfileEntity(
      id: userId,
      firstName: nameController.text,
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
      dashboardviewmodel.toggleBottomNavigationBar();
    }
    notifyListeners();
  }

  Future<void> getProfileDetails() async {
    final userId = await LocalStorageClass.getUserId();

    final result =
        await profileRepository.getProfile(GetProfileEntity(id: userId));

    if (result.status == 200) {
      emailController.text = result.response?.email ?? "";
      nameController.text = result.response?.firstName ?? "";
      phonenoController.text = result.response?.phoneNumber ?? "";
      dateOfBirthController.text = result.response?.dateOfBirth ?? "";
      result.response?.gender == ''
          ? null
          : result.response?.gender == null
              ? null
              : genderNotifier.value = result.response?.gender ?? '';
      profilePic = result.response?.profileImage ?? '';
      coverPic = result.response?.coverImage ?? '';
      kyc = result.response?.kycStatus ?? '';
    }
    notifyListeners();
  }

  // ignore: body_might_complete_normally_nullable
  Future<XFile?> cropFile(File fileimg) async {
    // ignore: unnecessary_null_comparison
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
      final croppedFile = File(cropimg!.path);
      return XFile(croppedFile.path);
    }
  }

  Future<void> accountDelete(BuildContext context) async {
    final userId = await LocalStorageClass.getUserId();
    Loaders.circularShowLoader(context);
    final result =
        await profileRepository.accountDelete(AccountDeleteEntity(id: userId));
    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      genderNotifier.value = null;
      Navigator.pushNamed(context, RouteList.accountDeletePopScreen);
    }
    notifyListeners();
  }
}
