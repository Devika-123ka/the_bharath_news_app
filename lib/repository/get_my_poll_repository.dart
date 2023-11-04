import 'package:the_bharat_news_app/models/Entity/get_my_polls_entity.dart';
import 'package:the_bharat_news_app/models/response/get_my_poll_resp.dart';

import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';

class PollsRepository{
  final baseCilent = BaseApiClient();
  
  Future<PollsResp> GetMyPollsList(PollsEntity pollsEntity ) async {
    final response = await baseCilent.postCall(ApiConstants.getMyPollsEndPoint,
        payload:pollsEntity.toJson());
    return PollsResp.fromJson(response);
  }
}