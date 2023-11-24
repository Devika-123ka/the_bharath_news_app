import 'package:the_bharat_news_app/models/Entity/notification_update_entity.dart';
import 'package:the_bharat_news_app/models/response/notification_update_resp.dart';

import '../models/Entity/notification_count_entity.dart';
import '../models/Entity/notification_entity.dart';
import '../models/response/notification_count.dart';
import '../models/response/notification_resp.dart';

import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';

class NotificationRepository{
  final baseCilent = BaseApiClient();
  
  Future<NotificationResp> GetMyNotificationList(NotificationEntity notificationEntity ) async {
    final response = await baseCilent.postCall(ApiConstants.notificationEndPoint,
        payload:notificationEntity.toJson());
    return NotificationResp.fromJson(response);
  }
  Future<GetNotificationCountResp> GetMyNotificationCount(NotificationCountEntity notificationCountEntity ) async {
    final response = await baseCilent.postCall(ApiConstants.notificationcountEndPoint,
        payload:notificationCountEntity.toJson());
    return GetNotificationCountResp.fromJson(response);
  }
   Future<NotificationUpdateResp> GetMyNotificationUpdate(NotificationUpdateEntity notificationUpdateEntity ) async {
    final response = await baseCilent.postCall(ApiConstants.notificationUpdateEndpoint,
        payload:notificationUpdateEntity.toJson());
    return NotificationUpdateResp.fromJson(response);
  }
}