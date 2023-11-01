import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view_model/notification_viewmodel.dart';
import 'all_feeds_viewmodel.dart';
import 'kyc_detail_update_viewmodel.dart';
import 'likes_view_model.dart';
import '../data/local_storage.dart';
import '../models/Entity/all_news_entity.dart';
import '../models/Entity/like_entity.dart';
import '../models/response/all_news_resp.dart';
import '../repository/feed_repository.dart';
import 'profile_view_model.dart';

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

  void updateScreenIndex(int newIndex, BuildContext context) {
    screenIndex = newIndex;
    notifyListeners();
    getTheDetails(newIndex, context);
  }

  getTheDetails(int index, BuildContext context) {
    /*
      Provider.of<DashBoardViewModel>(context,listen: false).getAllFeeds();
    Provider.of<LikesViewModel>(context,listen: false).GetMyLikesList();
    Provider.of<ProfileViewModel>(context,listen: false).GetProfileDetails();
     */
    switch (index) {
      case 0:
        Provider.of<LikesViewModel>(context, listen: false).getMyLikesList();
        break;
      case 1:
        Provider.of<KycDetailsUpdate>(context, listen: false)
            .getProfileDetails();
            Provider.of<AllFeedsViewModel>(context, listen: false)
            .getCreateNewsActive();
        break;
      case 2:
        getAllFeeds();
        break;
      case 3:
      Provider.of<NotificationViewModel>(context,listen: false).getMyNotification();
        break;
      case 4:
      Provider.of<ProfileViewModel>(context, listen: false).getProfileDetails();
        break;
      default:
    }
  }

  Future updateTheNewsFeedLike(bool isIncrement, String? FeedId) async {
    final post = newsData.firstWhere((p) => p.id == FeedId);
    post.isLike = isIncrement ? true : false;
    notifyListeners();
  }

  Future<void> getAllFeeds() async {
    final userId = await LocalStorage.getUserId();
    final result = await feedRepository.allNewsList(
        AllNewsEntity(page: '1', size: '150', createdById: userId));
    if (result.status == 200) {
      newsData = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> newsLike(String? postId) async {
    updateTheNewsFeedLike(true, postId);
    final userId = await LocalStorage.getUserId();
    final result = await feedRepository
        .addLike(LikeEntity(postId: postId, createdById: userId));
    if (result.status == 200) {}
    notifyListeners();
  }

  Future<void> newsUnLike(String? postId) async {
    updateTheNewsFeedLike(false, postId);
    final userId = await LocalStorage.getUserId();
    final result = await feedRepository
        .deleteLike(LikeEntity(postId: postId, createdById: userId));
    if (result.status == 200) {}
    notifyListeners();
  }
}
