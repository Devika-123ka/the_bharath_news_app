import 'package:the_bharat_news_app/models/Entity/feed_share_entity.dart';

import '../models/Entity/adding_preferences_entity.dart';
import '../models/Entity/get_add_preference.dart';
import '../models/Entity/kyc_role_type_entity.dart';
import '../models/Entity/add_feed_entity.dart';
import '../models/response/add_news_resp.dart';
import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';
import '../models/Entity/kyc_details_update_entity.dart';
import '../models/response/add_categories_resp.dart';
import '../models/response/add_states_resp.dart';
import '../models/response/adding_preference_resp.dart';
import '../models/response/feed_share_resp.dart';
import '../models/response/get_add_preference_resp.dart';
import '../models/response/kyc_details_resp.dart';

class CreateFeedRepository {
  final baseCilent = BaseApiClient();

  Future<AddStatesResp> addStatesList() async {
    final response = await baseCilent.getCall(
      ApiConstants.addStatesEndPoint,
    );
    return AddStatesResp.fromJson(response);
  }

  Future<KycUserDetailsResp> addKycDetails(
      KycUserDetailsEntity kycUserDetailsEntity) async {
    final response = await baseCilent.postCall(
        ApiConstants.addKycDetailsEndPoint,
        payload: kycUserDetailsEntity.toJson());
    return KycUserDetailsResp.fromJson(response);
  }

  Future<CategoryResp> addCategoryDetails() async {
    final response =
        await baseCilent.postCall(ApiConstants.addCategoryDetailsEndPoint);
    return CategoryResp.fromJson(response);
  }

  Future<AddFeedResp> addFeed(AddFeedEntity addFeedEntity) async {
    final response = await baseCilent.postCall(ApiConstants.addFeedEndPoint,
        payload: addFeedEntity.toJson());
    return AddFeedResp.fromJson(response);
  }

  Future<KycUserDetailsResp> addRoleTypeDetails(
      KycRoleTypeEntity kycRoleTypeEntity) async {
    final response = await baseCilent.postCall(
        ApiConstants.addKycDetailsEndPoint,
        payload: kycRoleTypeEntity.toJson());
    return KycUserDetailsResp.fromJson(response);
  }

  Future<AddPreferenceResp> addPreference(AddPreferenceEntity addPreferenceEntity) async {
    final response = await baseCilent.postCall(ApiConstants.addPreferenceEndPoint,
        payload: addPreferenceEntity.toJson());
    return AddPreferenceResp.fromJson(response);
  }

   Future<GetAddPreferenceResp> getAddPreference(GetAddPreferenceEntity getAddPreferenceEntity) async {
    final response = await baseCilent.postCall(ApiConstants.getAddPreferenceEndPoint,
        payload: getAddPreferenceEntity.toJson());
    return GetAddPreferenceResp.fromJson(response);
  }
   Future<FeedSharedResp> feedShared(FeedShareEntity feedShareEntity) async {
    final response = await baseCilent.postCall(ApiConstants.feedsharedEndpoint,
        payload: feedShareEntity.toJson());
    return FeedSharedResp.fromJson(response);
  }
}
