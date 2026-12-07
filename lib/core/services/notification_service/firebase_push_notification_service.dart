import 'dart:developer';
import 'package:ecommerce_clean_architecture/core/services/notification_service/push_notification_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: PushNotificationService)
class FirebasePushNotificationService implements PushNotificationService {
  FirebasePushNotificationService({
    required FirebaseMessaging firebaseMessaging,
  }) : _firebaseMessaging = firebaseMessaging;

  final FirebaseMessaging _firebaseMessaging;

  @override
  Future<String?> getDeviceToken() async {
    try {
      final settings = await _firebaseMessaging.requestPermission();
      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        return null;
      }
      String? token = await _firebaseMessaging.getToken();
      return token;
    } catch (e, stackTrace) {
      log(
        "Failed to retrieve FCM device token in FirebasePushNotificationService",
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }
}
