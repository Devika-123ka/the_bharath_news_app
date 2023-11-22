import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/Entity/adding_preferences_entity.dart';
import '../common/constants/string_constants.dart';
import '../common/extenstions/string_extenstions.dart';
import '../core/enums.dart';
import '../models/Entity/add_feed_entity.dart';
import '../repository/profile_repository.dart';
import '../common/constants/route_constant.dart';
import '../data/local_storage.dart';
import '../models/response/add_categories_resp.dart';
import '../models/response/add_states_resp.dart';
import '../repository/create_feed_repository.dart';
import '../utils/loaders.dart';
import '../utils/sucess_alert_dialog.dart';

class CreateFeedViewModel extends ChangeNotifier {
  final createFeedRepository = CreateFeedRepository();
  final profileRepository = ProfileRepository();
  CreateFeedViewModel() {
    getAllStates();
    getAllCategories();
  }
  ValueNotifier<String?> feedTypeNotifier = ValueNotifier(null);
  ValueNotifier<String?> statevalueNotifier = ValueNotifier(null);
  ValueNotifier<String?> distvalueNotifier = ValueNotifier(null);
  ValueNotifier<String?> categoryvalueNotifier = ValueNotifier(null);
  ValueNotifier<String?> contentTypeNotifier = ValueNotifier(null);
  ValueNotifier<List<String>?> preferedStateValueNotifier = ValueNotifier([]);
  ValueNotifier<List<String>?> preferedDistValueNotifier = ValueNotifier([]);
  ValueNotifier<List<String>?> preferedCategoryValueNotifier =
      ValueNotifier([]);
  String? selectedState;
  DateTime createdtime = DateTime.now();
  bool isChangePreference = false;
  List<AddStatesResponse> statesData = [];
  List<String> districtData = [];
  List<CategoryResponse> categoryData = [];
  TextEditingController createFeedTitle = TextEditingController();
  TextEditingController createFeedSubTitle = TextEditingController();
  TextEditingController youtubeurl = TextEditingController();
  TextEditingController statePerferenceValues = TextEditingController();
  TextEditingController districtPerferenceValues = TextEditingController();
  TextEditingController categoryPerferenceValues = TextEditingController();
  int _wordsNum = 0;
  int maximumwords = 20;

  final ImagePicker imagePicker = ImagePicker();
  SelectSource initialSource = SelectSource.gallery;

  List<XFile> feedImageList = [];
  String? feedPic;

  Future<void> selectFeedImages({
    SelectSource? source,
  }) async {
    try {
      final XFile? selectedImages = await imagePicker.pickImage(
          source: initialSource == source
              ? ImageSource.gallery
              : ImageSource.camera);
      if (selectedImages != null) {
        feedImageList.add(selectedImages);
        notifyListeners();
      } else {}
    } catch (e) {}
  }
  //  selectVideos() async{
  //    FilePickerResult? result=  await FilePicker.platform.pickFiles(
  //      type: FileType.video,
  //      allowMultiple: false,
  //    );
  // }
  // selectVideo() async {
  //   FilePickerResult? result = await FilePicker.platform.pickFiles(
  //     type: FileType.video,
  //     allowMultiple: false,
  //   );
  //   if (result != null) {
  //     final videoFile = result.files.single.bytes;
  //     _videoBytesNotifier.value = videoFile;
  //     // _videoPlayerController =
  //     //     VideoPlayerController.contentUri(videoFile as Uri);
  //   }
  // }

  Future uploadFeedImg(BuildContext context) async {
    Loaders.circularShowLoader(context);
    final result = await Future.wait(
        feedImageList.map((e) => profileRepository.fileUpload(File(e.path))));
    feedPic = result.first.fileUrl ?? '';
    Loaders.circularHideLoader(context);
    Navigator.pushNamed(context, RouteList.feedStepThree);
    notifyListeners();
  }

  int get wordsNum => _wordsNum;

  countWords() {
    var regExp = RegExp(r"\w+(\'\w+)?");
    int wordscount = regExp.allMatches(createFeedTitle.text).length;
    _wordsNum = wordscount;
    if (_wordsNum > maximumwords) {
      _wordsNum = wordscount;
      return 'enter 20 words only';
    }
    notifyListeners();
  }

  Future<void> getAllStates() async {
    final result = await createFeedRepository.addStatesList();
    if (result.status == 200) {
      print(result.response);
      statesData = result.response ?? [];
    }
    notifyListeners();
  }

  void filterDistricts() {
    statesData.where((element) {
      if (element.state == statevalueNotifier.value) {
        districtData = element.districts ?? [];
        distvalueNotifier.value = null;
      }
      return true;
    }).toList();
    notifyListeners();
  }

  List<String> multiDistrictData = [];
  void filterPerferncesDistricts(int index) {
    statesData.where((element) {
      if (element.state == preferedStateValueNotifier.value?[index]) {
        districtData = element.districts ?? [];
        preferedDistValueNotifier.value = [];
      }
      return true;
    }).toList();
    multiDistrictData.addAll(districtData);
    notifyListeners();
  }

  Future<void> getAllCategories() async {
    final result = await createFeedRepository.addCategoryDetails();
    if (result.status == 200) {
      print(result.message);
      categoryData = result.response ?? [];
    }
    notifyListeners();
  }

  bool validationDropDown(BuildContext context) {
    if (feedTypeNotifier.value == null) {
      showSnackBarMessage(
          context, StringConstants.pleaseSelectFeedType.t(context));
      return false;
    }
    if (statevalueNotifier.value == null) {
      showSnackBarMessage(
          context, StringConstants.pleaseSelectState.t(context));
      return false;
    }
    if (distvalueNotifier.value == null) {
      showSnackBarMessage(
          context, StringConstants.pleaseSelectDistrict.t(context));
      return false;
    }
    if (categoryvalueNotifier.value == null) {
      showSnackBarMessage(
          context, StringConstants.pleaseSelectCategory.t(context));
      return false;
    }

    return true;
  }

  Future<void> addNews(BuildContext context) async {
    final userId = await LocalStorage.getUserId();
    final result = await createFeedRepository.addFeed(AddFeedEntity(
        title: createFeedTitle.text,
        content: createFeedSubTitle.text,
        contentType: contentTypeNotifier.value,
        stage: statevalueNotifier.value,
        feedType: feedTypeNotifier.value,
        category: categoryvalueNotifier.value,
        createdById: userId,
        thumbNail: feedPic,
        youTubeUrl: youtubeurl.text,
        publishedAt: '$createdtime',
        status: 'InActive',
        district: distvalueNotifier.value));
    if (result.status == 200) {
      print(result.message);
      print(result);
      Navigator.pushNamed(context, RouteList.postCreatedSuccessScreen);
      feedTypeNotifier.value = null;
      statevalueNotifier.value = null;
      distvalueNotifier.value = null;
      categoryvalueNotifier.value = null;
      createFeedTitle.text = '';
      createFeedSubTitle.text = '';
      contentTypeNotifier.value = null;
      youtubeurl.text = "";
      feedImageList.clear();
    }
    notifyListeners();
  }

  Future<void> addPreferences(BuildContext context) async {
    final userId = await LocalStorage.getUserId();
    final result = await createFeedRepository.addPreference(AddPreferenceEntity(
      // category:,
      // districts: ,
      // state: ,
      userId: userId,
    ));
    if (result.status == 200) {
      print(result.message);
    }
  }

  changePerfernceValues() {
    statePerferenceValues.text = preferedStateValueNotifier.value!.isNotEmpty
        ? preferedStateValueNotifier.value!.join(',')
        : '';
    districtPerferenceValues.text = preferedDistValueNotifier.value!.isNotEmpty
        ? preferedDistValueNotifier.value!.join(',')
        : '';
    categoryPerferenceValues.text =
        preferedCategoryValueNotifier.value!.isNotEmpty
            ? preferedCategoryValueNotifier.value!.join(',')
            : '';
    notifyListeners();
  }
}
