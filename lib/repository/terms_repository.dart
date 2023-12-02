import 'package:the_bharat_news_app/models/Entity/terms_entity.dart';
import 'package:the_bharat_news_app/models/response/faq_resp.dart';
import 'package:the_bharat_news_app/models/response/terms_resp.dart';

import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';

class TermsRepository {
  final baseCilent = BaseApiClient();
  Future<TermsResp> termslist(TermsEntity termsEntity) async {
    final response = await baseCilent.postCall(ApiConstants.termsendpoint,
        payload: termsEntity.toJson());
    return TermsResp.fromJson(response);
  }

  Future<TermsResp> aboutusList(TermsEntity termsEntity) async {
    final response = await baseCilent.postCall(ApiConstants.termsendpoint,
        payload: termsEntity.toJson());
    return TermsResp.fromJson(response);
  }

  Future<FaqResp> faqList() async {
    final response = await baseCilent.getCall(
      ApiConstants.getFaqEndPoint,
    );
    return FaqResp.fromJson(response);
  }
}
