import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';

import '../models/Entity/active_response_entity.dart';
import '../models/Entity/get_post_user_polls_entity.dart';
import '../models/response/active_resp.dart';

class AllFeedNewsAndPollRepository {
  final baseCilent = BaseApiClient();

  Future<CreatedNewsActiveResponse> getMyPostsActiveAndInActive(
      ActiveEntity activeResponseEntity) async {
    final response = await baseCilent.postCall(
        ApiConstants.getMyPostsActiveAndInActive,
        payload: activeResponseEntity.toJson());
    return CreatedNewsActiveResponse.fromJson(response);
  }

  Future<CreatedNewsActiveResponse> getOtherPosts(
      GetPostUserPolls getPostUserPolls) async {
    final response = await baseCilent.postCall(
        ApiConstants.getPostUserPollsEndPoint,
        payload: getPostUserPolls.toJson());
    return CreatedNewsActiveResponse.fromJson(response);
  }
}
