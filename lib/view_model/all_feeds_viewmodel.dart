import 'package:flutter/material.dart';

import '../data/local_storage.dart';
import '../models/Entity/active_response_entity.dart';
import '../models/Entity/get_profile_entity.dart';
import '../models/response/active_resp.dart';
import '../models/response/get_profile_resp.dart';
import '../repository/all_feed_news_poll_repository.dart';
import '../repository/profile_repository.dart';

class AllFeedsViewModel extends ChangeNotifier {
  AllFeedsViewModel() {
    getCreatePollsActive();
    getCreatePollsInActive();
    getCreateNewsActive();
    getCreateNewsInActive();
  }

  final allFeedNewsAndPollRepository = AllFeedNewsAndPollRepository();
  final profileRepository = ProfileRepository();
  GetProfileResp? postUserDetails;
  List<ActiveResponse> pollsActiveList = [];
  List<ActiveResponse> pollsInActiveList = [];
  List<ActiveResponse> feedNewsActiveList = [];
  List<ActiveResponse> feedNewsInActiveList = [];
  List<ActiveResponse> postUserFeedsList = [];
  List<ActiveResponse> postUserPollsList = [];

  Future<void> getCreateNewsActive() async {
    final userId = await LocalStorage.getUserId();
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveEntity(
        page: "1",
        size: "100",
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
        size: "100",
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
        size: "100",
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
        size: "100",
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

  Future<void> getPostUserFeeds(String postId) async {
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveEntity(
        page: "1",
        size: "100",
        status: "Active",
        createdById: postId,
        feedType: "Feed",
      ),
    );
    if (result.status == 200) {
      postUserFeedsList = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> getPostUserPolls(String postId) async {
    final result =
        await allFeedNewsAndPollRepository.getMyPostsActiveAndInActive(
      ActiveEntity(
        page: "1",
        size: "100",
        status: "Active",
        createdById: postId,
        feedType: "Poll",
      ),
    );
    if (result.status == 200) {
      postUserPollsList = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> getPostUserProfile(String postId) async {
    final result =
        await profileRepository.getProfile(GetProfileEntity(id: postId));
    if (result.status == 200) {
      postUserDetails = result;
    }
    notifyListeners();
  }
}
