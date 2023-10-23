import 'package:flutter/material.dart';
import '../repository/like_repository.dart';

import '../data/local_storage.dart';
import '../models/Entity/get_likes_entity.dart';
import '../models/response/get_likes_res.dart';

class LikesViewModel extends ChangeNotifier {
  LikesViewModel() {
    getMyLikesList();
  }

  final likeRepository = LikeRepository();
  List<LikeResponse> likeList = [];
  String? likes;
  Future<void> getMyLikesList() async {
    final userId = await LocalStorage.getUserId();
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
}
