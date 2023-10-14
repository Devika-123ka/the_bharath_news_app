import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/response/feed_data_res.dart';

class DashBoardViewModel extends ChangeNotifier {
  int screenIndex = 2;
  int get fetchCurrentScreenIndex => screenIndex;
  List<NewsFeed>? feedData = [];

  DashBoardViewModel() {
    loadFeedData();
  }
  
  void updateScreenIndex(int newIndex) {
    screenIndex = newIndex;
    notifyListeners();
  }

  Future<void> loadFeedData() async {
    final jsonString =
        await rootBundle.loadString('assets/languages/feeddata.json');
    final jsonData = json.decode(jsonString);
    final data = FeedStaticDataRes.fromJson(jsonData);
    feedData = data.newsFeed;
    notifyListeners();
  }
}
