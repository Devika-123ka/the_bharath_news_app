
import 'package:the_bharat_news_app/models/response/get_likes_res.dart';

import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';
import '../models/Entity/get_likes_entity.dart';

class LikeRepository {
  final baseCilent = BaseApiClient();
  
  Future<GetLikesResponse> GetMyLikesList(GetLikesEntity getLikesEntity) async {
    final response = await baseCilent.postCall(ApiConstants.getAllMyLikes,
        payload: getLikesEntity.toJson());
    return GetLikesResponse.fromJson(response);
  }
}