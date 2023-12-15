import 'package:flutter/material.dart';
import '../models/Entity/followed_entity.dart';
import '../models/Entity/get_my_polls_entity.dart';
import '../models/Entity/like_entity.dart';
import '../models/response/followed_resp.dart';
import '../models/response/get_my_poll_resp.dart';
import '../repository/feed_repository.dart';
import '../repository/like_repository.dart';
import '../data/local_storage.dart';
import '../models/Entity/get_likes_entity.dart';
import '../models/response/get_likes_res.dart';

class LikesViewModel extends ChangeNotifier {
  LikesViewModel() {
    getMyLikesList();
    getMyPolls();
    getMyFollowers();
  }

  final likeRepository = LikeRepository();
  final feedRepository = FeedRepository();

  List<PollResponse> pollsList = [];
  List<LikeResponse> likeList = [];
  List<FollowedResponse> followedList = [];
  String? pollsvote;
  String? likes;
  String? followers;
  bool hideShareComponent = true;
  int SelectedIndex = 0;

  hideShareHeaderUpdate() {
    hideShareComponent = !hideShareComponent;
    notifyListeners();
  }

  Future updateTheLikedListLikes(bool isIncrement, String? FeedId) async {
    final post = likeList.firstWhere((p) => p.postId == FeedId);
    post.isLike = isIncrement ? true : false;
    post.newsPost?.likeCount = isIncrement
        ? post.newsPost!.likeCount! + 1
        : post.newsPost!.likeCount! - 1;
    notifyListeners();
  }

  Future updateTheFollowedListLike(bool isIncrement, String? FeedId) async {
    final post = followedList.firstWhere((p) => p.newsPost?.id == FeedId);
    post.newsPost?.isLike = isIncrement ? true : false;
    post.newsPost?.likeCount = isIncrement
        ? post.newsPost!.likeCount! + 1
        : post.newsPost!.likeCount! - 1;
    notifyListeners();
  }

  Future<void> newsLike(String? postId) async {
    final userId = await LocalStorageClass.getUserId();
    final result = await feedRepository
        .addLike(LikeEntity(postId: postId, createdById: userId));
    if (result.status == 200) {
      getMyLikesList();
    }
    notifyListeners();
  }

  Future<void> newsUnLike(String? postId) async {
    final userId = await LocalStorageClass.getUserId();
    final result = await feedRepository
        .deleteLike(LikeEntity(postId: postId, createdById: userId));
    if (result.status == 200) {
      getMyLikesList();
    }
    notifyListeners();
  }

  Future<void> getMyLikesList() async {
    final userId = await LocalStorageClass.getUserId();
    final result = await likeRepository.GetMyLikesList(
      GetLikesEntity(
        createdById: userId,
      ),
    );
    if (result.status == 200) {
      likeList = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> getMyPolls() async {
    final usersId = await LocalStorageClass.getUserId();
    final result = await likeRepository.GetMyPollsList(
      PollsEntity(
          createdById: usersId, feedType: 'Poll', page: "1", size: "100"),
    );
    if (result.status == 200) {
      pollsList = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> getMyFollowers() async {
    final usersId = await LocalStorageClass.getUserId();
    final result = await likeRepository.GetMyFollowedList(
      FollowedEntity(userId: usersId, page: "1", size: "100"),
    );
    if (result.status == 200) {
      followedList = result.response ?? [];
    }
    notifyListeners();
  }
}
