import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/Entity/all_news_entity.dart';
import '../models/response/all_news_resp.dart';
import '../models/response/feed_data_res.dart';
import '../repository/feed_repository.dart';

class DashBoardViewModel extends ChangeNotifier {
  final feedRepository= FeedRepository();

  bool isBottomNavigationBarVisible = true;

  int screenIndex = 2;
  int get fetchCurrentScreenIndex => screenIndex;
  List<NewsFeed>? feedData = [];
  List<NewsResponse> newsData = [];

  DashBoardViewModel() {
    getAllFeeds();
    //loadFeedData();
  }
  void toggleBottomNavigationBar() {
   isBottomNavigationBarVisible = !isBottomNavigationBarVisible;
    notifyListeners();
    print(isBottomNavigationBarVisible);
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

  Future<void> getAllFeeds()async{
    final result = await feedRepository.allNewsList(AllNewsEntity(
      page: '1',
      size: '150'
    ));
    if (result.status == 200) {
      newsData = result.response ?? [];
    }
    notifyListeners();
  }
}
