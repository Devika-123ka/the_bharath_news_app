import 'package:flutter/material.dart';
import '../models/Entity/followed_entity.dart';
import '../models/response/followed_resp.dart';
import '../repository/followed_repository.dart';
import '../data/local_storage.dart';

class FollowedViewModel extends ChangeNotifier {
  FollowedViewModel() {
    getMyFollowers();
  }

  final followedRepository = FollowedRepository();
  List<FollowedResponse> followedList = [];
  String? followers;
  Future<void> getMyFollowers() async {
    final usersId = await LocalStorage.getUserId();
    final result = await followedRepository.GetMyFollowedList(
      FollowedEntity(
        userId: usersId,
        page:"1",
        size:"10"
      ),
    );
    if (result.status == 200) {
      followedList=result.response??[];
    }
    notifyListeners();
  }
}