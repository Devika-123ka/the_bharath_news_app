import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/models/Entity/notification_count_entity.dart';
import 'package:the_bharat_news_app/models/Entity/notification_update_entity.dart';
import '../models/Entity/notification_entity.dart';
import '../models/response/notification_count.dart';
import '../models/response/notification_resp.dart';
import '../repository/notification_repository.dart';
import '../data/local_storage.dart';

class NotificationViewModel extends ChangeNotifier {
   bool hasNotification = false;
  NotificationViewModel() {
    getMyNotification();
    getNotificationCount();
  }

  final notificationRepository = NotificationRepository();
  List<NotificationResponse> notificationList = [];
  GetNotificationCountResp? response;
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
  Future<void> getNotificationCount() async {
    final usersId = await LocalStorage.getUserId();
    final result = await notificationRepository.GetMyNotificationCount(
      NotificationCountEntity(userId: usersId)
    );
    if (result.status == 200) {
    
    }
    notifyListeners();
  }
   Future<void> getNotificationUpdate() async {
    final usersId = await LocalStorage.getUserId();
    final result = await notificationRepository.GetMyNotificationUpdate(
      NotificationUpdateEntity(id: usersId,viewStatus: "Read")
    );
    if (result.status == 200) {
    
    }
    notifyListeners();
  }

}