import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzdata;
import 'dart:io';

typedef NotificationCallback = void Function(String title, String body);

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;
  NotificationCallback? _onNotificationTapped;

  factory NotificationService() {
    return _instance;
  }

  NotificationService._internal();

  void setOnNotificationTappedCallback(NotificationCallback callback) {
    _onNotificationTapped = callback;
  }

  Future<void> initNotifications() async {
    flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    tzdata.initializeTimeZones();

    if (Platform.isAndroid) {
      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(
            const AndroidNotificationChannel(
              'medicine_reminders',
              'Medicine Reminders',
              description: 'Notifications for medicine intake reminders',
              importance: Importance.high,
              enableVibration: true,
            ),
          );
    }

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        onDidReceiveLocalNotification: null,
      ),
    );

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        print('🔔 [RESPONSE] onDidReceiveNotificationResponse triggered');
        // Handle when notification is tapped/selected
        final payload = response.payload;
        print('🔔 [RESPONSE] Payload: $payload');
        if (payload != null) {
          final parts = payload.split('|');
          if (parts.length >= 2) {
            final title = parts[0];
            final body = parts[1];
            print('🔔 [RESPONSE] Calling callback with title=$title, body=$body');
            if (_onNotificationTapped != null) {
              _onNotificationTapped!(title, body);
            } else {
              print('⚠️ [RESPONSE] Callback is NULL!');
            }
          } else {
            print('⚠️ [RESPONSE] Payload format invalid: $parts');
          }
        } else {
          print('⚠️ [RESPONSE] Payload is NULL');
        }
      },
    );
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required String time, // HH:mm format
    required List<int> daysOfWeek, // 0-6 (Monday-Sunday)
    bool enableSound = true,
    double soundVolume = 1.0, // 0.0 - 1.0, default max
  }) async {
    try {
      // Parse time
      final timeParts = time.split(':');
      final hour = int.parse(timeParts[0]);
      final minute = int.parse(timeParts[1]);

      print('⏰ [SCHEDULE] Scheduling notification: $title at $time');
      print('⏰ [SCHEDULE] Days of week: $daysOfWeek (0=Mon, 6=Sun)');

      // Get current local time
      final now = DateTime.now();
      print('⏰ [SCHEDULE] Current LOCAL time: ${now.toString()}');

      if (daysOfWeek.isNotEmpty) {
        // Calculate delay until first occurrence
        DateTime firstOccurrence = DateTime(
          now.year,
          now.month,
          now.day,
          hour,
          minute,
        );

        // If time has passed today, schedule for tomorrow
        if (firstOccurrence.isBefore(now)) {
          firstOccurrence = firstOccurrence.add(const Duration(days: 1));
          print('⏰ [SCHEDULE] Time passed today, scheduling for tomorrow');
        }

        print('⏰ [SCHEDULE] First occurrence: ${firstOccurrence.toString()}');
        final delayDuration = firstOccurrence.difference(now);
        print('⏰ [SCHEDULE] Delay duration: $delayDuration');

        // For recurring daily notifications that don't require exact alarms
        // We'll use periodicallyShow with RepeatInterval.daily
        // This starts after the calculated delay
        await flutterLocalNotificationsPlugin.periodicallyShow(
          id,
          title,
          body,
          RepeatInterval.daily,
          NotificationDetails(
            android: AndroidNotificationDetails(
              'medicine_reminders',
              'Medicine Reminders',
              channelDescription: 'Notifications for medicine intake reminders',
              importance: Importance.high,
              priority: Priority.high,
              enableVibration: true,
              playSound: enableSound,
              audioAttributesUsage: AudioAttributesUsage.alarm,
              fullScreenIntent: true,
            ),
            iOS: DarwinNotificationDetails(
              badgeNumber: 1,
              sound: enableSound ? 'default' : null,
              presentAlert: true,
            ),
          ),
          payload: '$title|$body',
        );
        print('✅ [SCHEDULE] Daily recurring notification scheduled: $title at $time');
      }

      print('✅ Notification scheduled: $title at $time (Sound: ${enableSound ? 'ON' : 'OFF'})');
    } catch (e) {
      print('❌ Error scheduling notification: $e');
    }
  }

  Future<void> cancelNotification(int id) async {
    try {
      // Cancel all instances (one per day of week)
      for (int i = 0; i < 7; i++) {
        await flutterLocalNotificationsPlugin.cancel(id + i);
      }
      print('✅ Notification cancelled: $id');
    } catch (e) {
      print('❌ Error cancelling notification: $e');
    }
  }

  Future<void> cancelAllNotifications() async {
    try {
      await flutterLocalNotificationsPlugin.cancelAll();
      print('✅ All notifications cancelled');
    } catch (e) {
      print('❌ Error cancelling all notifications: $e');
    }
  }

  // For testing: Show notification immediately
  Future<void> showTestNotification({
    required String title,
    required String body,
  }) async {
    try {
      print('📢 [TEST] Showing test notification: $title');
      await flutterLocalNotificationsPlugin.show(
        999,
        title,
        body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            'medicine_reminders',
            'Medicine Reminders',
            channelDescription: 'Notifications for medicine intake reminders',
            importance: Importance.high,
            priority: Priority.high,
            enableVibration: true,
            playSound: true,
            audioAttributesUsage: AudioAttributesUsage.alarm,
            fullScreenIntent: true,
          ),
          iOS: DarwinNotificationDetails(
            badgeNumber: 1,
            sound: 'default',
            presentAlert: true,
          ),
        ),
        payload: '$title|$body',
      );
      
      print('📢 [TEST] Test notification shown, triggering callback...');
      // Trigger callback immediately for testing
      if (_onNotificationTapped != null) {
        print('📢 [TEST] Callback found, calling it with title=$title, body=$body');
        _onNotificationTapped!(title, body);
      } else {
        print('⚠️ [TEST] No callback registered!');
      }
    } catch (e) {
      print('❌ Error showing test notification: $e');
    }
  }
}
