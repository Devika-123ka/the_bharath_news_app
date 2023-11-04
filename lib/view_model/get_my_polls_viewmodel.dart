import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/models/Entity/get_my_polls_entity.dart';
import 'package:the_bharat_news_app/models/response/get_my_poll_resp.dart';
import 'package:the_bharat_news_app/repository/get_my_poll_repository.dart';

import '../data/local_storage.dart';

class PollsViewModel extends ChangeNotifier {
  PollsViewModel() {
    getMyPolls();
  }

  final pollsRepository = PollsRepository();
  List<PollResponse> pollsList = [];
  String? pollsvote;
  Future<void> getMyPolls() async {
    final usersId = await LocalStorage.getUserId();
    final result = await pollsRepository.GetMyPollsList(
      PollsEntity(
          createdById: usersId, feedType: 'Poll', page: "1", size: "100"),
    );
    if (result.status == 200) {
      pollsList = result.response ?? [];
    }
    notifyListeners();
  }
}
