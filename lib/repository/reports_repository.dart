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
}