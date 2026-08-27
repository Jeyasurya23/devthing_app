import 'dart:io';

import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/routes/router.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:go_router/go_router.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

class PushNotificationService {
  static const AndroidNotificationChannel _channel =
      AndroidNotificationChannel(
        'default_channel',
        'Default Notifications',
        description: 'General notifications',
        importance: Importance.high,
      );

  static Future<void> init() async {
    // Permission
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Android notification channel
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    // Initialize local notifications
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('ic_stat_notify'),
      iOS: DarwinInitializationSettings(),
    );

    await flutterLocalNotificationsPlugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        final context = rootNavigatorKey.currentContext;
        if (context != null) {
          context.pushNamed(AppRouteConstants.notificationRoute);
        }
      },
    );

    // Foreground notifications
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      await flutterLocalNotificationsPlugin.show(
        id: message.hashCode,
        title: message.notification?.title ?? '',
        body: message.notification?.body ?? '',
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'default_channel',
            'Default Notifications',
            channelDescription: 'General notifications',
            importance: Importance.max,
            priority: Priority.high,
            icon: 'ic_stat_notify',
          ),
          iOS: DarwinNotificationDetails(),
        ),
        payload: 'notification',
      );
    });

    // App opened from background notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _openNotificationScreen();
    });

    // App opened from terminated notification
    final initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {
      Future.delayed(const Duration(milliseconds: 500), () {
        _openNotificationScreen();
      });
    }

    // App launched from local notification
    final launchDetails =
        await flutterLocalNotificationsPlugin
            .getNotificationAppLaunchDetails();

    if (launchDetails?.didNotificationLaunchApp ?? false) {
      Future.delayed(const Duration(milliseconds: 500), () {
        _openNotificationScreen();
      });
    }
  }

  static Future<String?> requestPermissionAndGetToken() async {
    return FirebaseMessaging.instance.getToken();
  }

  static Future<String?> getCurrentToken() {
    return FirebaseMessaging.instance.getToken();
  }

  static Stream<String> get onTokenRefresh =>
      FirebaseMessaging.instance.onTokenRefresh;

  static String get platform => Platform.isAndroid ? "android" : "ios";

  static void _openNotificationScreen() {
  final navigator = rootNavigatorKey.currentState;
    if (navigator == null) return;

    navigator.pushNamed(AppRouteConstants.notificationRoute);
  }
}