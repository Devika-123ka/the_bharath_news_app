import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/models/response/add_states_resp.dart';
import 'package:the_bharat_news_app/repository/feed_repository.dart';

class CreateFeedViewModel extends ChangeNotifier {
  final addStatesRepository = AddStatesRepository();

  CreateFeedViewModel() {
    getAllStates();
  }
   ValueNotifier<String?> statevalueNotifier = ValueNotifier(null);
     ValueNotifier<String?> distvalueNotifier = ValueNotifier(null);
  String? selectedState;
  List<AddStatesResponse> statesData = [];
  List<String> districtdata = [];

  TextEditingController createFeedTitle = TextEditingController();
  TextEditingController createFeedSubTitle = TextEditingController();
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
    final result = await addStatesRepository.addStatesList();
    if (result.status == 200) {
      print(result.response);
      statesData = result.response ?? [];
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
}
