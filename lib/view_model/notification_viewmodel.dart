import 'package:flutter/material.dart';
import '../models/Entity/notification_entity.dart';
import '../models/response/notification_resp.dart';
import '../repository/notification_repository.dart';
import '../data/local_storage.dart';

class NotificationViewModel extends ChangeNotifier {
   bool hasNotification = false;
  NotificationViewModel() {
    getMyNotification();
  }

  final notificationRepository = NotificationRepository();
  List<NotificationResponse> notificationList = [];
  String? notifications;
  Future<void> getMyNotification() async {
    final usersId = await LocalStorage.getUserId();
    final result = await notificationRepository.GetMyNotificationList(
      NotificationEntity(
        userId: usersId
      ),
    );
    if (result.status == 200) {
      notificationList=result.response??[];
    }
    notifyListeners();
  }
}