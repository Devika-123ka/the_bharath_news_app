import 'package:flutter/material.dart';

import '../data/local_storage.dart';
import '../models/Entity/active_response_entity.dart';
import '../models/response/active_resp.dart';
import '../repository/all_feed_news_poll_repository.dart';

class CreatedNewsActiveViewModel extends ChangeNotifier {
  CreatedNewsActiveViewModel() {
    getMyPostsActiveAndInActive();
  }
  final allFeedNewsAndPollRepository = AllFeedNewsAndPollRepository();
  List<ActiveResponse> postActiveAndInActive = [];
  
  Future<void> getMyPostsActiveAndInActive() async {
    final userId = await LocalStorage.getUserId();
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveResponseEntity(
        createdById: userId,
        status: "Active",
        page: "1",
        size: "10",
      ),
    );
    if (result.status == 200) {
      postActiveAndInActive = result.response ?? [];
    }
    notifyListeners();
  }
}
