import 'package:flutter/material.dart';
import '../models/Entity/add_vote_entity.dart';
import '../repository/add_vote_repository.dart';
import '../data/local_storage.dart';

class AddFeedViewModel extends ChangeNotifier {
  final addvoteRepository=AddVoteRepository();
  Future<void> addVotes() async {
    final userId = await LocalStorage.getUserId();
    final result = await addvoteRepository.addvote(AddVoteEntity(
       // createdById: ,
       // postId: ,
       // voteType: ,
       ));
    if (result.status == 200) {
      print(result.message);
      print(result);
     ;
    }
    notifyListeners();
  }
}
