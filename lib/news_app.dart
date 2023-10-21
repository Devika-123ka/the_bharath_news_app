import 'package:firebase_messaging/firebase_messaging.dart';
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('Handling a background message: ${message.messageId}');

}
class FirebasePushNotifications{
  final firebaseMessaging= FirebaseMessaging.instance;
  Future<void> initNotifications() async{
    await firebaseMessaging.requestPermission();
    final token= await firebaseMessaging.getToken();
    print("ApiToken: $token");
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  }

}