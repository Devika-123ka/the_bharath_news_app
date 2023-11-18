import 'package:the_bharat_news_app/models/Entity/dont_recommended_entity.dart';
import 'package:the_bharat_news_app/models/response/dont_recomended_resp.dart';

import '../models/Entity/report_entity.dart';
import '../models/response/report_resp.dart';
import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';

class ReportRepository {
  final baseCilent = BaseApiClient();
   Future<ReportResp> reportFeeds(ReportEntity reportEntity) async {
    final response = await baseCilent.postCall(ApiConstants.reportEndpoint,
        payload: reportEntity.toJson());
    return  ReportResp.fromJson(response);
  }
  Future<DontRecommendedResp> dontRecommnded(DontRecomendedEntity dontRecomendedEntity) async {
    final response = await baseCilent.postCall(ApiConstants.dontRecommendedEndPoint,
        payload: dontRecomendedEntity.toJson());
    return  DontRecommendedResp.fromJson(response);
    }
}