import '../models/Entity/add_vote_entity.dart';
import '../models/response/add_vote_resp.dart';
import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';

class AddVoteRepository {
  final baseCilent = BaseApiClient();

 Future<AddVoteResp> addvote(AddVoteEntity addVoteEntity) async {
    final response = await baseCilent.postCall(ApiConstants.addVoteEndPoint,
        payload: addVoteEntity.toJson());
    return AddVoteResp.fromJson(response);
  }
  
}