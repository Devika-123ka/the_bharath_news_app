import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/repository/like_repository.dart';

import '../models/Entity/get_likes_entity.dart';
import '../models/response/get_likes_res.dart';

class LikesViewModel extends ChangeNotifier {
  LikesViewModel() {
    GetMyLikesList();
  }

  final likeRepository = LikeRepository();
  List<LikeResponse> likeList = [];
  String? likes;
  Future<void> GetMyLikesList() async {
    final result = await likeRepository.GetMyLikesList(
      GetLikesEntity(
        createdById: "02c167cb-a961-4dc0-abbe-c03bcbef0970",
      ),
    );
    if (result.status == 200) {
      likeList = result.response ?? [];
    }
    notifyListeners();
  }
}
