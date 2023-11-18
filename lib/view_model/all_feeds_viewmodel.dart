import 'package:flutter/material.dart';

import '../data/local_storage.dart';
import '../models/Entity/active_response_entity.dart';
import '../models/response/active_resp.dart';
import '../repository/all_feed_news_poll_repository.dart';

class AllFeedsViewModel extends ChangeNotifier {
  AllFeedsViewModel() {
    getCreatePollsActive();
    getCreatePollsInActive();
    getCreateNewsActive();
    getCreateNewsInActive();
  }
  final allFeedNewsAndPollRepository = AllFeedNewsAndPollRepository();
  List<ActiveResponse> pollsActiveList = [];
  List<ActiveResponse> pollsInActiveList = [];
  List<ActiveResponse> feedNewsActiveList = [];
  List<ActiveResponse> feedNewsInActiveList = [];

  Future<void> getCreateNewsActive() async {
    final userId = await LocalStorage.getUserId();
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveEntity(
        page: "1",
        size: "10",
        status: "Active",
        createdById: userId,
        feedType: "Feed",
      ),
    );
    if (result.status == 200) {
      feedNewsActiveList = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> getCreateNewsInActive() async {
    final userId = await LocalStorage.getUserId();
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveEntity(
        page: "1",
        size: "10",
        status: "InActive",
        createdById: userId,
        feedType: "Feed",
      ),
    );
    if (result.status == 200) {
      feedNewsInActiveList = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> getCreatePollsActive() async {
    final userId = await LocalStorage.getUserId();
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveEntity(
        page: "1",
        size: "10",
        status: "Active",
        createdById: userId,
        feedType: "Poll",
      ),
    );
    if (result.status == 200) {
      pollsActiveList = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> getCreatePollsInActive() async {

    final userId = await LocalStorage.getUserId();
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveEntity(
        page: "1",
        size: "10",
        status: "InActive",
        createdById: userId,
        feedType: "Poll",
      ),
    );
    if (result.status == 200) {
      pollsInActiveList = result.response ?? [];
    }
    notifyListeners();
  }
  
}