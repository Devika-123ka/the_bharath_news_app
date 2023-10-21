import 'package:flutter/material.dart';

import '../data/local_storage.dart';
import '../models/Entity/all_news_entity.dart';
import '../models/Entity/like_entity.dart';
import '../models/response/all_news_resp.dart';
import '../repository/feed_repository.dart';

class DashBoardViewModel extends ChangeNotifier {
  final feedRepository = FeedRepository();

  bool isBottomNavigationBarVisible = true;

  int screenIndex = 2;
  int get fetchCurrentScreenIndex => screenIndex;
  List<NewsResponse> newsData = [];

  DashBoardViewModel() {
    getAllFeeds();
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

  Future updateTheNewsFeedLike(bool isIncrement, String? FeedId) async {
    final post = newsData.firstWhere((p) => p.id == FeedId);
    post.isLike = isIncrement ? true : false;
    notifyListeners();
  }

  Future<void> getAllFeeds() async {
    final result = await feedRepository.allNewsList(AllNewsEntity(
        page: '1',
        size: '150',
        createdById: '089042e9-1525-4ad4-8d45-5da7eb4f9b07'));
    if (result.status == 200) {
      newsData = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> newsLike(String? postId) async {
    updateTheNewsFeedLike(true, postId);
    final userId = await LocalStorage.getUserId();
    final result = await feedRepository.addLike(LikeEntity(
        postId: postId, createdById: '089042e9-1525-4ad4-8d45-5da7eb4f9b07'));
    if (result.status == 200) {
      //  newsData = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> newsUnLike(String? postId) async {
    updateTheNewsFeedLike(false, postId);
    final userId = await LocalStorage.getUserId();
    final result = await feedRepository.deleteLike(LikeEntity(
        postId: postId, createdById: '089042e9-1525-4ad4-8d45-5da7eb4f9b07'));
    if (result.status == 200) {
      //  newsData = result.response ?? [];
    }
    notifyListeners();
  }
}
