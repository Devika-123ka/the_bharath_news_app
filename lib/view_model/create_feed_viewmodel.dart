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
  ValueNotifier<List<String>?> statevalueNotifier = ValueNotifier([]);
  ValueNotifier<List<String>?> distvalueNotifier = ValueNotifier([]);
  ValueNotifier<List<String>?> categoryvalueNotifier = ValueNotifier([]);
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

  List<String> newsDistrictData = [];
  void filterDistricts(int index) {
    statesData.where((element) {
      if (element.state == statevalueNotifier.value?[index]) {
        districtData = element.districts ?? [];
        distvalueNotifier.value = [];
      }
      return true;
    }).toList();
    if (newsDistrictData.contains(districtData)) {
      newsDistrictData.remove(districtData);
    }
    newsDistrictData.addAll(districtData);
    notifyListeners();
  }

  void filterPerferncesDistricts() {
    multiDistrictData.clear();
    for (var state in preferedStateValueNotifier.value ?? []) {
      final disticts = statesData
          .where((element) => element.state == state)
          .toList()
          .first
          .districts;
      multiDistrictData.addAll(disticts ?? []);
    }
    

//statesData

    /*statesData.where((element) {
      if (element.state == preferedStateValueNotifier.value?.map((e) => e)) {
        districtData = element.districts ?? [];
        multiDistrictData = element.districts ?? [];
        print(districtData);
        print('districtdate...............$multiDistrictData');
        preferedDistValueNotifier.value = [];
      }
      return true;
    }).toList();
    // if(multiDistrictData.contains(districtData)){
    //   multiDistrictData.remove(districtData);
    // }
    // multiDistrictData.addAll(districtData);*/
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
        stage: statevalueNotifier.value!.join(', '),
        feedType: feedTypeNotifier.value,
        category: categoryvalueNotifier.value!.join(', '),
        createdById: userId,
        thumbNail: feedPic,
        youTubeUrl: youtubeurl.text,
        publishedAt: '$createdtime',
        status: 'InActive',
        district: distvalueNotifier.value!.join(', ')));
    if (result.status == 200) {
      print(result.message);
      print(result);
      Navigator.pushNamed(context, RouteList.postCreatedSuccessScreen);
      feedTypeNotifier.value = null;
      statevalueNotifier.value = [];
      distvalueNotifier.value = [];
      categoryvalueNotifier.value = [];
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

  changeSelectedValues() {
    selectedStateValues.text = statevalueNotifier.value!.isNotEmpty
        ? statevalueNotifier.value!.join(',')
        : '';
    selectedDistrictValues.text = distvalueNotifier.value!.isNotEmpty
        ? distvalueNotifier.value!.join(',')
        : '';
    selecyedCategoryValues.text = categoryvalueNotifier.value!.isNotEmpty
        ? categoryvalueNotifier.value!.join(',')
        : '';
    notifyListeners();
  }
}
