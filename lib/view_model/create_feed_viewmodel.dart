import 'package:flutter/material.dart';

class CreateFeedViewModel extends ChangeNotifier {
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
}
