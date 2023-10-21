import 'package:the_bharat_news_app/models/Entity/kyc_details_update_entity.dart';
import 'package:the_bharat_news_app/models/response/add_categories_resp.dart';
import 'package:the_bharat_news_app/models/response/kyc_details_resp.dart';

import '../models/response/add_states_resp.dart';

import '../models/Entity/all_news_entity.dart';
import '../models/response/all_news_resp.dart';
import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';

class FeedRepository {
  final baseCilent = BaseApiClient();
  
  Future<AllNewsResp> allNewsList(AllNewsEntity allNewsEntity) async {
    final response = await baseCilent.postCall(ApiConstants.allNewsEndPoint,
        payload: allNewsEntity.toJson());
    return AllNewsResp.fromJson(response);
  }
  
}




