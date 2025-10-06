// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:scrs/Authentication/Auth_gate.dart';
// import 'package:scrs/notification_service.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   print("🔔 Background message: ${message.notification?.title}");
// }

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();

//   // Background handler
//   FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

//   // Initialize notifications
//   final notificationService = NotificationService();
//   await notificationService.init();
//   await Supabase.initialize(
//     url: "https://cwafhrejeeejzrksrdcc.supabase.co",
//     anonKey:
//         "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImN3YWZocmVqZWVlanpya3NyZGNjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgzMjY5NDMsImV4cCI6MjA3MzkwMjk0M30.fc1tWqyD_XIu80vX1NO_-TkyHA-iglZ9kVO0IbSQ-uA",
//   );
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       navigatorKey: navigatorKey,
//       theme: ThemeData(scaffoldBackgroundColor: Colors.white),
//       debugShowCheckedModeBanner: false,
//       home: AuthGate(),
//     );
//   }
// }

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:scrs/Authentication/AuthServices.dart';
import 'package:scrs/notification_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("🔔 Background message: ${message.notification?.title}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    // Web needs explicit FirebaseOptions
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDFJyKb2S54NW8gNPW2sExN1ANFy-Z7PWE",
        authDomain: "srcs-15987.firebaseapp.com",
        projectId: "srcs-15987",
        storageBucket: "srcs-15987.firebasestorage.app",
        messagingSenderId: "212789361973",
        appId: "1:212789361973:web:19e333d8afc675c630a07c",
      ),
    );
  } else {
    // Mobile auto-detects from google-services.json / plist
    await Firebase.initializeApp();
  }

  // Background handler
  if (!kIsWeb) {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }
  // Initialize notifications
  final notificationService = NotificationService();
  await notificationService.init();

  await Supabase.initialize(
    url: "https://cwafhrejeeejzrksrdcc.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImN3YWZocmVqZWVlanpya3NyZGNjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgzMjY5NDMsImV4cCI6MjA3MzkwMjk0M30.fc1tWqyD_XIu80vX1NO_-TkyHA-iglZ9kVO0IbSQ-uA",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorSchemeSeed: Colors.red,
      ),
      debugShowCheckedModeBanner: false,
      home: AuthGate(),
    );
  }
}
