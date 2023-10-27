import 'package:flutter/material.dart';

import '../data/local_storage.dart';
import '../models/Entity/active_response_entity.dart';
import '../models/response/active_resp.dart';
import '../repository/all_feed_news_poll_repository.dart';

class CreatedNewsActiveViewModel extends ChangeNotifier {
  CreatedNewsActiveViewModel() {
    getCreateNewsActive();
    getCreateNewsInActive();
  }
  final allFeedNewsAndPollRepository = AllFeedNewsAndPollRepository();
  List<ActiveResponse> postActive = [];
  List<ActiveResponse> postInActive = [];
  Future<void> getCreateNewsActive() async {
    final userId = await LocalStorage.getUserId();
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveEntity(
        createdById: userId,
        status: "Active",
        page: "1",
        size: "10",
        contentType: "Feed",
      ),
    );
    if (result.status == 200) {
      postActive = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> getCreateNewsInActive() async {
    final userId = await LocalStorage.getUserId();
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveEntity(
        createdById: userId,
        status: "InActive",
        page: "1",
        size: "10",
        contentType: "Feed",
      ),
    );
    if (result.status == 200) {
      postInActive = result.response ?? [];
    }
    notifyListeners();
  }
}
