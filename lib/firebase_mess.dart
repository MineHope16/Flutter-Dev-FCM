import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';

// This handler must be a top-level function (not a class method)
// to be used as a background message handler.
@pragma('vm:entry-point')
Future<void> handleBackgroundNotifications(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  // You'll need to import `firebase_core` for this.
  // await Firebase.initializeApp();
}

class FirebaseMess {
  final msgService = FirebaseMessaging.instance;

  Future<void> initMessage() async {
    await msgService.requestPermission();

    final token = await msgService.getToken();
    debugPrint("Firebase Messaging Token: $token");

    FirebaseMessaging.onBackgroundMessage(handleBackgroundNotifications);
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint("Got a message whilst in the foreground!");
      debugPrint("Message data: ${message.data}");
    });
  }
}
