import 'package:the_bharat_news_app/models/Entity/news_search_entity.dart';
import 'package:the_bharat_news_app/models/response/news_search_resp.dart';

import '../models/Entity/add_vote_entity.dart';
import '../models/Entity/all_news_entity.dart';
import '../models/Entity/feed_view_entity.dart';
import '../models/Entity/like_entity.dart';
import '../models/response/add_vote_resp.dart';
import '../models/response/all_news_resp.dart';
import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';
import '../models/response/feed_view_resp.dart';
import '../models/response/like_res.dart';

class FeedRepository {
  final baseCilent = BaseApiClient();
  
  Future<AllNewsResp> allNewsList(AllNewsEntity allNewsEntity) async {
    final response = await baseCilent.postCall(ApiConstants.allNewsEndPoint,
        payload: allNewsEntity.toJson());
    return AllNewsResp.fromJson(response);
  }

  Future<LikeResponse> addLike(LikeEntity likeEntity) async {
    final response = await baseCilent.postCall(ApiConstants.addLikeEndPoint,
        payload: likeEntity.toJson());
    return LikeResponse.fromJson(response);
  }

  Future<LikeResponse> deleteLike(LikeEntity likeEntity) async {
    final response = await baseCilent.postCall(ApiConstants.deleteLikeEndPoint,
        payload: likeEntity.toJson());
    return LikeResponse.fromJson(response);
  }
  
  Future<AddVoteResp> addvote(AddVoteEntity addVoteEntity) async {
    final response = await baseCilent.postCall(ApiConstants.addVoteEndPoint,
        payload: addVoteEntity.toJson());
    return AddVoteResp.fromJson(response);
  }
   Future<FeedViewResp> feedView(FeedViewEntity feedViewEntity) async {
    final response = await baseCilent.postCall(ApiConstants.feedViewEndPoint,
        payload: feedViewEntity.toJson());
    return FeedViewResp.fromJson(response);
  }
   Future<SearchNewsResp> searchNews(NewsSearchEntity newsSearchEntity) async {
    final response = await baseCilent.postCall(ApiConstants.searchNewsEndpoint,
        payload: newsSearchEntity.toJson());
    return SearchNewsResp.fromJson(response);
  }
  
}




