import 'package:flutter/material.dart';
import '../models/Entity/notification_count_entity.dart';
import '../models/Entity/notification_entity.dart';
import '../models/response/notification_count.dart';
import '../models/response/notification_resp.dart';
import '../repository/notification_repository.dart';
import '../data/local_storage.dart';

class NotificationViewModel extends ChangeNotifier {
  bool hasNotification = false;
  final notificationRepository = NotificationRepository();
  List<NotificationResponse> notificationList = [];
  GetNotificationCountResp? response;
  String? notifications;
  NotificationViewModel() {
    getNotificationCount();
  }
  Future<void> getMyNotification() async {
    final usersId = await LocalStorageClass.getUserId();
    final result = await notificationRepository.GetMyNotificationList(
      NotificationEntity(userId: usersId),
    );
    if (result.status == 200) {
      notificationList = result.response ?? [];
    }
    notifyListeners();
  }

  Future<void> getNotificationCount() async {
    final usersId = await LocalStorageClass.getUserId();
    final result = await notificationRepository.GetMyNotificationCount(
        NotificationCountEntity(userId: usersId));
    if (result.status == 200) {
      response = result;
    }
    notifyListeners();
  }
}
