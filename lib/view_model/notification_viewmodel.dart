import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/models/Entity/notification_entity.dart';
import 'package:the_bharat_news_app/models/response/notification_resp.dart';
import 'package:the_bharat_news_app/repository/notification_repository.dart';
import '../data/local_storage.dart';

class NotificationViewModel extends ChangeNotifier {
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