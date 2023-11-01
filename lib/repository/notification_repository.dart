import '../models/Entity/notification_entity.dart';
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
}