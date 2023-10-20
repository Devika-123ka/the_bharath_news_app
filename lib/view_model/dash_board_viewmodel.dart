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
        createdById: 'a1ecf3a6-d2cb-4dbb-8621-2c4a9a7527b3'));
    if (result.status == 200) {
      newsData = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> newsLike(String? postId) async {
    updateTheNewsFeedLike(true, postId);
    final userId = await LocalStorage.getUserId();
    final result = await feedRepository.addLike(LikeEntity(
        postId: postId, createdById: 'a1ecf3a6-d2cb-4dbb-8621-2c4a9a7527b3'));
    if (result.status == 200) {
      //  newsData = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> newsUnLike(String? postId) async {
    updateTheNewsFeedLike(false, postId);
    final userId = await LocalStorage.getUserId();
    final result = await feedRepository.deleteLike(LikeEntity(
        postId: postId, createdById: 'a1ecf3a6-d2cb-4dbb-8621-2c4a9a7527b3'));
    if (result.status == 200) {
      //  newsData = result.response ?? [];
    }
    notifyListeners();
  }
}
