import 'package:the_bharat_news_app/models/Entity/notification_entity.dart';
import 'package:the_bharat_news_app/models/response/notification_resp.dart';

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