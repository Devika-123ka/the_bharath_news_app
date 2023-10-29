import 'dart:io';

import 'package:flutter/material.dart';

import '../data/local_storage.dart';
import '../models/Entity/active_response_entity.dart';
import '../models/response/active_resp.dart';
import '../repository/all_feed_news_poll_repository.dart';

class CreatedPollsActiveViewModel extends ChangeNotifier {
  CreatedPollsActiveViewModel() {
    getCreatePollsActive();
    getCreatePollsInActive();
  }
  final allFeedNewsAndPollRepository = AllFeedNewsAndPollRepository();
  List<ActiveResponse> postActive = [];
  List<ActiveResponse> postInActive = [];
  Future<void> getCreatePollsActive() async {
    final userId = await LocalStorage.getUserId();
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveEntity(
        createdById: userId,
        status: "Active",
        page: "1",
        size: "10",
        contentType: "Poll",
      ),
    );
    if (result.status == 200) {
      postActive = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> getCreatePollsInActive() async {
    final userId = await LocalStorage.getUserId();
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveEntity(
        createdById: userId,
        status: "InActive",
        page: "1",
        size: "10",
        contentType: "Poll",
      ),
    );
    if (result.status == 200) {
      postInActive = result.response ?? [];
    }
    notifyListeners();
  }
}
