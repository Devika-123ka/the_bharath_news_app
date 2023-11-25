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
 List<String>? statevalueNotifier =[];
  List<String>? distvalueNotifier = [];
  List<String>? categoryvalueNotifier = [];
  ValueNotifier<String?> contentTypeNotifier = ValueNotifier(null);
  List<String>? preferedStateValueNotifier = [];
  List<String>? preferedDistValueNotifier = [];
  List<String>? preferedCategoryValueNotifier = [];
  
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
  TextEditingController selectedStateValues = TextEditingController();
  TextEditingController selectedDistrictValues = TextEditingController();
  TextEditingController selecyedCategoryValues = TextEditingController();
  int _wordsNum = 0;
  int maximumwords = 20;

  final ImagePicker imagePicker = ImagePicker();
  SelectSource initialSource = SelectSource.gallery;

  List<XFile> feedImageList = [];
  String? feedPic;
  List<String> multiDistrictData = [];
  List<String> newsDistrictData = [];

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
      statesData.sort((a, b) => a.state!.compareTo(b.state!));
    }
    notifyListeners();
  }

  
  void filterDistricts() {
   newsDistrictData.clear();
    for (var state in statevalueNotifier?? []) {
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
    final userId = await LocalStorage.getUserId();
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
    }
    notifyListeners();
  }

  Future<void> addPreferences(BuildContext context) async {
    final userId = await LocalStorage.getUserId();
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

  changePerfernceValues() {
    statePerferenceValues.text = preferedStateValueNotifier!.isNotEmpty
        ? preferedStateValueNotifier!.join(',')
        : '';
    districtPerferenceValues.text = preferedDistValueNotifier!.isNotEmpty
        ? preferedDistValueNotifier!.join(',')
        : '';
    categoryPerferenceValues.text =
        preferedCategoryValueNotifier!.isNotEmpty
            ? preferedCategoryValueNotifier!.join(',')
            : '';
    notifyListeners();
  }

  changeSelectedValues() {
    selectedStateValues.text = statevalueNotifier!.isNotEmpty
        ? statevalueNotifier!.join(',')
        : '';
    selectedDistrictValues.text = distvalueNotifier!.isNotEmpty
        ? distvalueNotifier!.join(',')
        : '';
    selecyedCategoryValues.text = categoryvalueNotifier!.isNotEmpty
        ? categoryvalueNotifier!.join(',')
        : '';
    notifyListeners();
  }

  void filterData(String value) {
    List<String> filteredData = [];

    if (value.isEmpty) {
        filteredData.addAll(multiDistrictData);
    } else {
        filteredData = multiDistrictData
            .where((element) =>
                element.toLowerCase().contains(value.toLowerCase()))
            .toList();
    }
   final data=filteredData+multiDistrictData;
    // Convert the filtered data to a set to remove duplicates
    Set<String> uniqueFilteredData = data.toSet();

    // Convert the set back to a list to maintain the list structure
    multiDistrictData = uniqueFilteredData.toList();

    notifyListeners();
}
}
