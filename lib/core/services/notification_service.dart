import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {

  final FirebaseMessaging _messaging =
      FirebaseMessaging.instance;

  Future<void> initialize() async {

    // Demande permission
    NotificationSettings settings =
    await _messaging.requestPermission();

    print("Permission : ${settings.authorizationStatus}");

    // Token appareil
    String? token = await _messaging.getToken();

    print("FCM TOKEN : $token");
  }
}