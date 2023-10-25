import 'package:flutter/material.dart';

import '../data/local_storage.dart';
import '../models/Entity/active_response_entity.dart';
import '../models/response/active_resp.dart';
import '../repository/all_feed_news_poll_repository.dart';

class CreatedNewsActiveViewModel extends ChangeNotifier {
  CreatedNewsActiveViewModel() {
    getCreateNewsActive();
  }
  final allFeedNewsAndPollRepository = AllFeedNewsAndPollRepository();
  List<ActiveResponse> postActiveAndInActive = [];
  
  Future<void> getCreateNewsActive() async {
    final userId = await LocalStorage.getUserId();
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveResponseEntity(
        createdById: '7b204601-ae52-4c3c-81b0-fc54ef56b1a9',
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
