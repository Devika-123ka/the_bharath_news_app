
import '../models/Entity/followed_entity.dart';
import '../models/Entity/get_my_polls_entity.dart';
import '../models/response/followed_resp.dart';
import '../models/response/get_likes_res.dart';

import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';
import '../models/Entity/get_likes_entity.dart';
import '../models/response/get_my_poll_resp.dart';

class LikeRepository {
  final baseCilent = BaseApiClient();
  
  Future<GetLikesResponse> GetMyLikesList(GetLikesEntity getLikesEntity) async {
    final response = await baseCilent.postCall(ApiConstants.getAllMyLikes,
        payload: getLikesEntity.toJson());
    return GetLikesResponse.fromJson(response);
  }
   Future<PollsResp> GetMyPollsList(PollsEntity pollsEntity ) async {
    final response = await baseCilent.postCall(ApiConstants.getMyPollsEndPoint,
        payload:pollsEntity.toJson());
    return PollsResp.fromJson(response);
  }
  Future<FollowedResp> GetMyFollowedList(FollowedEntity followedEntity ) async {
    final response = await baseCilent.postCall(ApiConstants.getFollowedEndPoint,
        payload:followedEntity.toJson());
    return FollowedResp.fromJson(response);
  }
}