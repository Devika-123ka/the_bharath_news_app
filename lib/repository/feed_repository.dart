import 'package:the_bharat_news_app/models/Entity/all_news_entity.dart';
import 'package:the_bharat_news_app/models/response/all_news_resp.dart';

import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';

class FeedRepository{
  final baseCilent = BaseApiClient();
  Future<AllNewsResp> allNewsList(AllNewsEntity allNewsEntity)async{
     final response= await baseCilent.postCall(ApiConstants.allNewsEndPoint,payload: allNewsEntity.toJson());
return AllNewsResp.fromJson(response);
  }
}