// //
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class NotificationService {
//   final FirebaseMessaging _messaging = FirebaseMessaging.instance;
//   static final FlutterLocalNotificationsPlugin _localNotifications =
//       FlutterLocalNotificationsPlugin();

//   Future<void> init() async {
//     // 🔹 Request permission (important for iOS)
//     NotificationSettings settings = await _messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );

//     debugPrint("🔔 Permission: ${settings.authorizationStatus}");

//     // 🔹 Get FCM token
//     String? token = await _messaging.getToken();
//     debugPrint("📱 Device FCM Token: $token");

//     // 🔹 Subscribe all users to "allUsers" topic
//     await _messaging.subscribeToTopic("allUsers");

//     // 🔹 Init local notifications
//     const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const iosSettings = DarwinInitializationSettings();
//     const initSettings = InitializationSettings(
//       android: androidSettings,
//       iOS: iosSettings,
//     );

//     await _localNotifications.initialize(
//       initSettings,
//       onDidReceiveNotificationResponse: (response) {
//         debugPrint("📲 Notification tapped: ${response.payload}");
//       },
//     );

//     // 🔹 Foreground messages
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       if (message.notification != null) {
//         debugPrint(
//           "🔔 Foreground: ${message.notification?.title} - ${message.notification?.body}",
//         );
//         _showNotification(message.notification!.title, message.notification!.body);
//       }
//     });

//     // 🔹 When user taps a notification (app opened from background)
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       debugPrint("📲 Notification tapped: ${message.notification?.title}");
//     });
//   }

//   // Show local notification
//   void _showNotification(String? title, String? body) async {
//     const androidDetails = AndroidNotificationDetails(
//       'default_channel', // channel id
//       'General Notifications', // channel name
//       importance: Importance.high,
//       priority: Priority.high,
//     );

//     const details = NotificationDetails(android: androidDetails);

//     await _localNotifications.show(
//       0, // notification id
//       title ?? "No Title",
//       body ?? "No Body",
//       details,
//     );
//   }
// }

// // To access context inside service
// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    // 🔹 Request permission (important for iOS)
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    debugPrint("🔔 Permission: ${settings.authorizationStatus}");

    // 🔹 Get FCM token
    String? token = await _messaging.getToken();
    debugPrint("📱 Device FCM Token: $token");

    // 🔹 Subscribe all users to "allUsers" topic
    await _messaging.subscribeToTopic("allUsers");

    // 🔹 Init local notifications
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const iosSettings = DarwinInitializationSettings();
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (response) {
        debugPrint("📲 Notification tapped: ${response.payload}");
      },
    );

    // 🔹 Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.notification != null) {
        debugPrint(
          "🔔 Foreground: ${message.notification?.title} - ${message.notification?.body}",
        );
        _showNotification(
          message.notification!.title,
          message.notification!.body,
        );
      }
    });

    // 🔹 When user taps a notification (app opened from background)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint("📲 Notification tapped: ${message.notification?.title}");
    });
  }

  // Show local notification
  void _showNotification(String? title, String? body) async {
    const androidDetails = AndroidNotificationDetails(
      'default_channel', // channel id
      'General Notifications', // channel name
      importance: Importance.high,
      priority: Priority.high,
    );

    const details = NotificationDetails(android: androidDetails);

    await _localNotifications.show(
      0, // notification id
      title ?? "No Title",
      body ?? "No Body",
      details,
    );
  }
}

// To access context inside service
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
