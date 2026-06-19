import 'dart:io';
import 'dart:math';
import 'dart:developer' as developer;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:study_mate/firebase_options.dart';

class NotificationsController {
  late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;
  AndroidNotificationChannel channel = const AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'This channel is used for important notifications.',
    importance: Importance.high,
  );

  Future<void> initialize() async {
    await FirebaseMessaging.instance.getInitialMessage();
    await requestPermission();
    setupInteractMessage();
    FirebaseMessaging.onMessage.listen((RemoteMessage event) {
      messageHandler(event);
    });
    await setupNotificationPlugin();
  }

  Future<void> messageHandler(RemoteMessage message) async {
    try {
      developer.log("Push notification(data) payload data is ${message.data}");
      developer
          .log("Notification payload data is ${message.notification?.toMap()}");

      final notificationTitle = message.notification?.title;
      final notificationBody = message.notification?.body;

      if (message.notification != null &&
          (Platform.isAndroid || Platform.isIOS)) {
        final notificationStyle = BigTextStyleInformation(
          "$notificationBody",
          contentTitle: '<b>${(notificationTitle)}</b>',
          htmlFormatContentTitle: true,
          summaryText: "$notificationBody",
          htmlFormatSummaryText: false,
        );

        if (Platform.isIOS) return;
        await flutterLocalNotificationsPlugin.show(
          Random().nextInt(1000),
          notificationTitle,
          notificationBody,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              channelDescription: channel.description,
              importance: Importance.high,
              styleInformation: notificationStyle,
            ),
            iOS: const DarwinNotificationDetails(
              presentSound: true,
              sound: 'notification.caf',
            ),
          ),
        );
      }
    } on Exception catch (e, s) {
      developer.log("something went wrong", error: e, stackTrace: s);
    }
  }

  Future<void> requestPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  Future<void> setupNotificationPlugin() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/launcher_icon');

    final DarwinInitializationSettings darwinInitializationSettings =
        DarwinInitializationSettings(
      notificationCategories: [
        DarwinNotificationCategory(
          'demoCategory',
          actions: <DarwinNotificationAction>[
            DarwinNotificationAction.plain(
              'id_2',
              'Action 2',
              options: <DarwinNotificationActionOption>{
                DarwinNotificationActionOption.foreground,
              },
            ),
          ],
          options: <DarwinNotificationCategoryOption>{
            DarwinNotificationCategoryOption.allowAnnouncement,
            DarwinNotificationCategoryOption.allowInCarPlay,
          },
        )
      ],
    );

    InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: darwinInitializationSettings,
    );
    flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) {
        messageHandler(details as RemoteMessage);
      },
      onDidReceiveBackgroundNotificationResponse: background,
    );
  }

  Future<void> setupInteractMessage() async {
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      developer.log("Push notification tap: ${initialMessage.data}");
    }

    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      developer.log("Push notification on message opened app: ${event.data}");
    });
  }

  /// create local notification
  Future<void> createLocalNotification(
      {required String title, required String body}) async {
    await setupNotificationPlugin();

    StyleInformation notificationStyle = BigTextStyleInformation(
      body,
      contentTitle: '<b>${(title)}</b>',
      htmlFormatContentTitle: true,
      summaryText: body,
      htmlFormatSummaryText: false,
    );

    await flutterLocalNotificationsPlugin.show(
      Random().nextInt(1000),
      title,
      body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channel.id,
          channel.name,
          channelDescription: channel.description,
          importance: Importance.high,
          styleInformation: notificationStyle,
        ),
        iOS: const DarwinNotificationDetails(
          presentSound: true,
          sound: 'notification.caf',
        ),
      ),
    );
  }
}

void background(NotificationResponse res) {
  initializeFirebase();
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (message.data.isNotEmpty) {
    final notificationController = NotificationsController();
    await notificationController.messageHandler(message);
  }
}

Future<void> initializeFirebase() async {
  if (Firebase.apps.isEmpty) {
    var app = await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    var auth = FirebaseAuth.instanceFor(app: app);
    auth.setLanguageCode('en');
  }
  await NotificationsController().initialize();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
}
