import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';

import '../models/Entity/active_response_entity.dart';
import '../models/response/active_resp.dart';

class AllFeedNewsAndPollRepository {
  final baseCilent = BaseApiClient();

  Future<CreatedNewsActiveResponse> getMyPostsActiveAndInActive(
      ActiveResponseEntity activeResponseEntity) async {
    final response = await baseCilent.postCall(
        ApiConstants.getMyPostsActiveAndInActive,
        payload: activeResponseEntity.toJson());
        
    return CreatedNewsActiveResponse.fromJson(response);
  }
}
