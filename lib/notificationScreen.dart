import 'package:flutter/material.dart';
import 'package:scrs/notification_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final NotificationService _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    _notificationService.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sudanese Red Crescent Society")),
      body: const Center(
        child: Text(
          "Welcome to SRCS App 🚑\nYou'll get announcements here.",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
