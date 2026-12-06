import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Task 26: Local Notifications Service Implementation
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    try {
      await _plugin.initialize(settings);
      _initialized = true;
    } catch (_) {
      // Gracefully fallback when running on Web / Desktop preview
      _initialized = false;
    }
  }

  Future<void> triggerTestNotification({
    required BuildContext context,
    required String title,
    required String body,
  }) async {
    if (_initialized) {
      try {
        const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
          'habit_pulse_reminders',
          'Habit Reminders',
          channelDescription: 'Daily habit and task reminder alerts',
          importance: Importance.max,
          priority: Priority.high,
        );

        const NotificationDetails details = NotificationDetails(
          android: androidDetails,
          iOS: DarwinNotificationDetails(),
        );

        await _plugin.show(1001, title, body, details);
      } catch (_) {
        // Fallback to in-app banner below
      }
    }

    if (context.mounted) {
      ScaffoldMessenger.of(context).clearMaterialBanners();
      ScaffoldMessenger.of(context).showMaterialBanner(
        MaterialBanner(
          backgroundColor: Colors.indigo.shade700,
          leading: const Icon(Icons.notifications_active, color: Colors.white, size: 28),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                body,
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => ScaffoldMessenger.of(context).hideCurrentMaterialBanner(),
              child: const Text('DISMISS', style: TextStyle(color: Colors.amberAccent)),
            ),
          ],
        ),
      );
    }
  }
}
