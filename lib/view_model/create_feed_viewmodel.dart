import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/Entity/feed_share_entity.dart';
import '../models/Entity/get_add_preference.dart';
import '../models/response/get_add_preference_resp.dart';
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
import 'package:image_cropper/image_cropper.dart';

class CreateFeedViewModel extends ChangeNotifier {
  final createFeedRepository = CreateFeedRepository();
  final profileRepository = ProfileRepository();
  CreateFeedViewModel() {
    getAllStates();
    getAllCategories();
  }
  ValueNotifier<String?> feedTypeNotifier = ValueNotifier(null);
  List<String>? statevalueNotifier = [];
  List<String>? distvalueNotifier = [];
  List<String>? categoryvalueNotifier = [];
  ValueNotifier<String?> contentTypeNotifier = ValueNotifier(null);
  List<String>? preferedStateValueNotifier = [];
  List<String>? preferedDistValueNotifier = [];
  List<String>? preferedCategoryValueNotifier = [];
  List<String>? preferedstate = [];
  int wordcount= 20 ;
  int get wordCount => wordcount;
  int subtitlewordcount=60;
  int get subtitlewordCount => subtitlewordcount;
  String? selectedState;
  DateTime createdtime = DateTime.now();
  bool isChangePreference = false;
  List<AddStatesResponse> statesData = [];
  List<String> districtData = [];
  List<String> states = [];
  List<String> category = [];
  List<CategoryResponse> categoryData = [];
  GetAddPreferenceResponse? getPreferenceData;
  TextEditingController createFeedTitle = TextEditingController();
  TextEditingController createFeedSubTitle = TextEditingController();
  TextEditingController youtubeurl = TextEditingController();
  TextEditingController statePerferenceValues = TextEditingController();
  TextEditingController districtPerferenceValues = TextEditingController();
  TextEditingController categoryPerferenceValues = TextEditingController();
  TextEditingController selectedStateValues = TextEditingController();
  TextEditingController selectedDistrictValues = TextEditingController();
  TextEditingController selecyedCategoryValues = TextEditingController();
  int _wordsNum = 0;
  int maximumwords = 20;

  final ImagePicker imagePicker = ImagePicker();
  SelectSource initialSource = SelectSource.gallery;

  List<XFile> feedImageList = [];
  String? feedPic;
  bool isselected = false;
  bool isdistrictselected = false;
  bool iscategoryselected = false;
  bool isnewsstateselected = false;
  bool isnewsdistrictselected = false;
  bool isnewscategoryselected = false;
  List<String> multiDistrictData = [];
  List<String> newsDistrictData = [];
  List<String> statepreferdata = [];

   void updateWordCount(String text) {
    wordcount =20-text.split(' ').length;
    notifyListeners();
  }

void updatesubtitleWordCount(String text) {
  subtitlewordcount =60-text.split(' ').length;
    notifyListeners();
  }


  void toggleselected() {
    isselected = !isselected;
    notifyListeners();
  }

  void statenavigation(BuildContext context) {
    statevalueNotifier!.clear();
    Navigator.pushNamed(context, RouteList.stateSelection);
    notifyListeners();
  }

  void toggledistrictselected() {
    isdistrictselected = !isdistrictselected;
    notifyListeners();
  }

  void togglecategoryselected() {
    iscategoryselected = !iscategoryselected;
    notifyListeners();
  }

  void togglenewsstateselected() {
    isnewsstateselected = !isnewsstateselected;
    notifyListeners();
  }

  void togglenewsdistrictselected() {
    isnewsdistrictselected = !isnewsdistrictselected;
    notifyListeners();
  }

  void togglenewscategoryselected() {
    isnewscategoryselected = !isnewscategoryselected;
    notifyListeners();
  }

  Future<void> selectFeedImages({
    SelectSource? source,
  }) async {
    try {
      final XFile? selectedImages = await imagePicker.pickImage(
          source: initialSource == source
              ? ImageSource.gallery
              : ImageSource.camera);
      if (selectedImages != null) {
        final cropImage = await cropFile(File(selectedImages.path));

        feedImageList.add(cropImage!);

        notifyListeners();
      } else {}
      // if (selectedImages != null) {
      //   feedImageList.add(selectedImages);
      //   notifyListeners();
      // } else {}
    } catch (e) {}
  }

  Future uploadFeedImg(BuildContext context) async {
    Loaders.circularShowLoader(context);
    final result = await Future.wait(
        feedImageList.map((e) => profileRepository.fileUpload(File(e.path))));
    feedPic = result.first.fileUrl ?? '';
    Loaders.circularHideLoader(context);
    Navigator.pushNamed(context, RouteList.feedStepThree);
    notifyListeners();
  }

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
      statesData.sort((a, b) => a.state!.compareTo(b.state!));
      states = result.response!.map((e) => e.state.toString()).toList();
    }
    notifyListeners();
  }

  void filterDistricts() {
    newsDistrictData.clear();
    for (var state in statevalueNotifier ?? []) {
      final disticts = statesData
          .where((element) => element.state == state)
          .toList()
          .first
          .districts;
      newsDistrictData.addAll(disticts ?? []);
      newsDistrictData.sort((a, b) => a.compareTo(b));
    }
    notifyListeners();
  }

  void filterPerferncesDistricts() {
    multiDistrictData.clear();
    for (var state in preferedStateValueNotifier ?? []) {
      final disticts = statesData
          .where((element) => element.state == state)
          .toList()
          .first
          .districts;
      multiDistrictData.addAll(disticts ?? []);
      multiDistrictData.sort((a, b) => a.compareTo(b));
    }
    notifyListeners();
  }

  Future<void> getAllCategories() async {
    final result = await createFeedRepository.addCategoryDetails();
    if (result.status == 200) {
      print(result.message);
      categoryData = result.response ?? [];
      categoryData.sort((a, b) => a.categoryName!.compareTo(b.categoryName!));
      category =
          result.response!.map((e) => e.categoryName.toString()).toList();
    }
    notifyListeners();
  }

  bool validationDropDown(BuildContext context) {
    if (feedTypeNotifier.value == null) {
      showSnackBarMessage(
          context, StringConstants.pleaseSelectFeedType.t(context));
      return false;
    }
    if (statevalueNotifier == null) {
      showSnackBarMessage(
          context, StringConstants.pleaseSelectState.t(context));
      return false;
    }
    if (distvalueNotifier == null) {
      showSnackBarMessage(
          context, StringConstants.pleaseSelectDistrict.t(context));
      return false;
    }
    if (categoryvalueNotifier == null) {
      showSnackBarMessage(
          context, StringConstants.pleaseSelectCategory.t(context));
      return false;
    }

    return true;
  }

  Future<void> addNews(BuildContext context) async {
    final userId = await LocalStorageClass.getUserId();
    final result = await createFeedRepository.addFeed(AddFeedEntity(
        title: createFeedTitle.text,
        content: createFeedSubTitle.text,
        contentType: contentTypeNotifier.value,
        stage: statevalueNotifier!.join(', '),
        feedType: feedTypeNotifier.value,
        category: categoryvalueNotifier!.join(', '),
        createdById: userId,
        thumbNail: feedPic,
        youTubeUrl: youtubeurl.text,
        publishedAt: '$createdtime',
        status: 'InActive',
        district: distvalueNotifier!.join(', ')));
    if (result.status == 200) {
      print(result.message);
      print(result);
      Navigator.pushNamed(context, RouteList.postCreatedSuccessScreen);
      feedTypeNotifier.value = null;
      statevalueNotifier!.clear();
      distvalueNotifier!.clear();
      categoryvalueNotifier!.clear();
      selectedStateValues.clear();
      selectedDistrictValues.clear();
      selecyedCategoryValues.clear();
      createFeedTitle.text = '';
      createFeedSubTitle.text = '';
      contentTypeNotifier.value = null;
      youtubeurl.text = "";
      feedImageList.clear();
      isnewsstateselected = false;
      isnewsdistrictselected = false;
      isnewscategoryselected = false;
    }
    notifyListeners();
  }

  Future<void> addPreferences(BuildContext context) async {
    final userId = await LocalStorageClass.getUserId();
    final result = await createFeedRepository.addPreference(AddPreferenceEntity(
      category: categoryPerferenceValues.text,
      districts: districtPerferenceValues.text,
      state: statePerferenceValues.text,
      userId: userId,
    ));
    if (result.status == 200) {
      showSnackBarMessage(context, result.message ?? "");
      Navigator.pushNamedAndRemoveUntil(
          context, RouteList.homeScreen, (route) => false);
    }
  }

  Future<void> getAllPreferencesdata() async {
    final userId = await LocalStorageClass.getUserId();
    final result = await createFeedRepository
        .getAddPreference(GetAddPreferenceEntity(userId: userId));
    if (result.status == 200) {
      getPreferenceData = result.response;
      districtPerferenceValues.text = result.response?.districts ?? '';
      statePerferenceValues.text = result.response?.state ?? "";
      categoryPerferenceValues.text = result.response?.category ?? "";
      //preferedstate=(result.response?.state??[]) as List<String>?;
    }
    notifyListeners();
  }

  changePerfernceValues() {
    statePerferenceValues.text = preferedStateValueNotifier!.isNotEmpty
        ? preferedStateValueNotifier!.join(',')
        : '';
    districtPerferenceValues.text = preferedDistValueNotifier!.isNotEmpty
        ? preferedDistValueNotifier!.join(',')
        : '';
    categoryPerferenceValues.text = preferedCategoryValueNotifier!.isNotEmpty
        ? preferedCategoryValueNotifier!.join(',')
        : '';
    notifyListeners();
  }

  changeSelectedValues() {
    selectedStateValues.text =
        statevalueNotifier!.isNotEmpty ? statevalueNotifier!.join(',') : '';
    selectedDistrictValues.text =
        distvalueNotifier!.isNotEmpty ? distvalueNotifier!.join(',') : '';
    selecyedCategoryValues.text = categoryvalueNotifier!.isNotEmpty
        ? categoryvalueNotifier!.join(',')
        : '';
    notifyListeners();
  }

  void filterDistrictsPreferenceData(String value) {
    List<String> filteredData = [];
    if (value.isEmpty) {
      filteredData.addAll(multiDistrictData);
    } else {
      filteredData = multiDistrictData
          .where(
              (element) => element.toLowerCase().contains(value.toLowerCase()))
          .toList();
    }
    final data = filteredData + multiDistrictData;
    Set<String> uniqueFilteredData = data.toSet();
    multiDistrictData = uniqueFilteredData.toList();
    notifyListeners();
  }

  void filterDistrictsSelectionData(String value) {
    List<String> filteredData = [];
    if (value.isEmpty) {
      filteredData.addAll(newsDistrictData);
    } else {
      filteredData = newsDistrictData
          .where(
              (element) => element.toLowerCase().contains(value.toLowerCase()))
          .toList();
    }
    final data = filteredData + newsDistrictData;
    Set<String> uniqueFilteredData = data.toSet();
    newsDistrictData = uniqueFilteredData.toList();
    notifyListeners();
  }

  void filterstatesPreferenceData(String value) {
    List<String> filteredstateData = [];
    if (value.isEmpty) {
      filteredstateData.addAll(states);
    } else {
      filteredstateData = states
          .where(
              (element) => element.toLowerCase().contains(value.toLowerCase()))
          .toList();
    }
    final data = filteredstateData + states;
    Set<String> uniqueFilteredDataa = data.toSet();
    states = uniqueFilteredDataa.toList();
    notifyListeners();
  }

  void filtercategoryPreferenceData(String value) {
    List<String> filteredcategoryData = [];
    if (value.isEmpty) {
      filteredcategoryData.addAll(category);
    } else {
      filteredcategoryData = category
          .where(
              (element) => element.toLowerCase().contains(value.toLowerCase()))
          .toList();
    }
    final data = filteredcategoryData + category;
    Set<String> uniqueFilteredDataa = data.toSet();
    category = uniqueFilteredDataa.toList();
    notifyListeners();
  }

  Future<void> newsFeddShared(BuildContext context, String? postId) async {
    final userId = await LocalStorageClass.getUserId();
    final result = await createFeedRepository
        .feedShared(FeedShareEntity(postId: postId, createdById: userId));
    if (result.status == 200) {
      showSnackBarMessage(context, result.message ?? '');
    } else {
      showSnackBarMessage(context, result.message ?? '');
    }
    notifyListeners();
  }
/*void filterStatePreferenceData(String value) {
    List<String> filteredData = [];
    
    final statesda=statesData.where((element) 
     {
      element.state;
    return true;
    }
    ).toList();
    statepreferdata.addAll(statesda as Iterable<String>);
    if (value.isEmpty) {
      filteredData.addAll(statepreferdata);
    } else {
        filteredData = newsDistrictData
            .where((element) =>
                element.toLowerCase().contains(value.toLowerCase()))
            .toList();
    }
   final data=filteredData+newsDistrictData;
    Set<String> uniqueFilteredData = data.toSet();
    newsDistrictData = uniqueFilteredData.toList();
    notifyListeners();
}*/
}
