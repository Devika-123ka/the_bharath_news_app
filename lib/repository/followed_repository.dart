import '../models/Entity/followed_entity.dart';
import '../models/response/followed_resp.dart';
import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';

class FollowedRepository{
  final baseCilent = BaseApiClient();
  
  Future<FollowedResp> GetMyFollowedList(FollowedEntity followedEntity ) async {
    final response = await baseCilent.postCall(ApiConstants.getFollowedEndPoint,
        payload:followedEntity.toJson());
    return FollowedResp.fromJson(response);
  }
}