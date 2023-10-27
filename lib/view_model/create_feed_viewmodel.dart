import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../common/constants/route_constant.dart';
import '../data/local_storage.dart';
import '../models/response/add_categories_resp.dart';
import '../models/response/add_states_resp.dart';
import '../repository/create_feed_repository.dart';
import '../utils/sucess_alert_dialog.dart';
import 'image_picker_viewmodel.dart';

class CreateFeedViewModel extends ChangeNotifier {
  final createFeedRepository = CreateFeedRepository();
  CreateFeedViewModel() {
    getAllStates();
    getAllCategories();
  }
   ValueNotifier<String?> newfeedvalueNotifier = ValueNotifier(null);
  ValueNotifier<String?> statevalueNotifier = ValueNotifier(null);
  ValueNotifier<String?> distvalueNotifier = ValueNotifier(null);
  ValueNotifier<String?> categoryvalueNotifier = ValueNotifier(null);
   ValueNotifier<String?> imagevalueNotifier = ValueNotifier(null);
  String? selectedState;
  DateTime createdtime=DateTime.now();
  List<AddStatesResponse> statesData = [];
  List<String> districtdata = [];
  List<CategoryResponse> categoryData = [];
  TextEditingController createFeedTitle = TextEditingController();
  TextEditingController createFeedSubTitle = TextEditingController();
  TextEditingController youtubeurl = TextEditingController();
  int _wordsNum = 0;
  int maximumwords = 20;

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
 // List<AddStatesResponse> uniqueList = statesData.where((data) => Set<AddStatesResponse>().add(data)).toList();

    }
    notifyListeners();
  }

  void filterDistricts() {
    statesData.where((element) {
      if (element.state == statevalueNotifier.value) {
        districtdata = element.districts ?? [];
        distvalueNotifier.value = null;
      }
      return true;
    }).toList();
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
  bool validationDropDown(BuildContext context){
    if(newfeedvalueNotifier.value == null){
      showSnackBarMessage(context,"Please select feed type");
      return false;
    }
     if(statevalueNotifier.value == null){
      showSnackBarMessage(context,"Please select state");
      return false;
    }
     if(distvalueNotifier.value == null){
      showSnackBarMessage(context,"Please select district");
      return false;
    }
     if(categoryvalueNotifier.value == null){
      showSnackBarMessage(context,"Please select category");
      return false;
    }

    return true;
  }
  
    Future<void> addNews(BuildContext context) async {
      final userId = await LocalStorage.getUserId();
        final img = Provider.of<ImageSelector>(context, listen: false);
    final payload = {
    'title': createFeedTitle.text,
    'content':createFeedSubTitle.text,
    'contentType':imagevalueNotifier.value,
    'stage':statevalueNotifier.value,
    'feedType':newfeedvalueNotifier.value,
    'category':categoryvalueNotifier.value,
    'createdById':userId,
    'file':img.image?.path,
    'youTubeUrl':youtubeurl.text,
    'publishedAt':createdtime,
    'status':'InActive',
    'district':distvalueNotifier.value
    };

    print(payload);
    final uploadformData = convertMapToFormData(payload);
    final result = await createFeedRepository.addFeed(uploadformData);
    if (result.status == 200) {
      print(result.message);
    Navigator.pushNamed(context, RouteList.postCreatedSuccessScreen);
   newfeedvalueNotifier.value = null;
   statevalueNotifier.value = null;
   distvalueNotifier.value = null;
   categoryvalueNotifier.value = null;
   createFeedTitle.text = '';
   createFeedSubTitle.text='';
   imagevalueNotifier.value=null;
   img.deleteImage();
   youtubeurl.text="";
    /*  showDialog(
          context: context,
          builder: (_) {
            return AlertDialog(
              title: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.9,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(ImageConstants.sucessimg,
                          width: MediaQuery.of(context).size.width * 0.2),
                      Text(
                        "Profile Updated Successfully",
                        style: TextStyles.body1(
                            color: AppColors.searchcolor, fontSize: 20),
                      ),
                      Text(
                        "You can edit anytime if you need.",
                        style:
                            TextStyles.body2(color: AppColors.sub_title_color),
                      )
                    ],
                  ),
                ),
              ),
            );
          });*/
    }
    notifyListeners();
  }
}


