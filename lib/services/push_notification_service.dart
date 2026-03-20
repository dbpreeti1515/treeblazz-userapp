import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../data/repositories/auth_repository.dart';
import '../data/repositories/user_repository.dart';

/// Top level function to handle background messages
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  log('Handling a background message: ${message.messageId}');
  // You can add your custom background logic here (e.g., updating local DB)
}

class PushNotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  UserRepository get _userRepository {
    if (Get.isRegistered<UserRepository>()) return Get.find<UserRepository>();
    return Get.put(UserRepository());
  }

  static const String _channelId = 'tb_driver_high_importance_channel';
  static const String _channelName = 'High Importance Notifications';
  static const String _channelDescription =
      'This channel is used for important notifications.';

  Future<void> initialize() async {
    // 1. Request Permission
    await _requestPermission();

    // 2. Setup Local Notifications for Foreground
    await _setupLocalNotifications();

    // 3. Setup message handlers
    _setupMessageHandlers();

    // 4. Get FCM Token (for backend target mapping)
    await getToken();

    // 5. Start listening to token refresh
    onTokenRefresh();
  }

  Future<void> _requestPermission() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    log('User granted permission: ${settings.authorizationStatus}');
  }

  Future<void> _setupLocalNotifications() async {
    // Android setup
    const AndroidInitializationSettings androidInitSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS setup
    const DarwinInitializationSettings iosInitSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidInitSettings,
      iOS: iosInitSettings,
    );

    await _localNotificationsPlugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        log('Local Notification Tapped: ${response.payload}');
        // Handle local notification tap
        // If you pass 'orderId' in the payload during _showLocalNotification:
        if (response.payload != null) {
          // Logic to extract ID and navigate
          // Get.toNamed('/orderDetails', arguments: response.payload);
        }
      },
      onDidReceiveBackgroundNotificationResponse: null, // Depending on setup
    );

    AndroidNotificationChannel channel = const AndroidNotificationChannel(
      _channelId,
      _channelName,
      description: _channelDescription,
      importance: Importance.max,
    );

    await _localNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  void _setupMessageHandlers() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.notification != null) {
        _showLocalNotification(message);
      }
    });

    // UPDATE 1: Handle Taps when app is in Background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      log('App opened via notification click');
      _handleMessageClick(message); // Calling your navigation logic here
    });

    // UPDATE 2: Handle App Opened from Terminated State
    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        log('Terminated app opened via notification');
        _handleMessageClick(message); // Calling your navigation logic here
      }
    });
  }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    if (notification != null && android != null) {
      await _localNotificationsPlugin.show(
        id: notification.hashCode,
        title: notification.title,
        body: notification.body,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            _channelName,
            channelDescription: _channelDescription,
            importance: Importance.max,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        // Payload can be used to pass data to the tap handler
        payload: message.data.toString(),
      );
    }
  }

  /// Retrieves the current FCM token to send to the backend
  Future<String?> getToken() async {
    log('Attempting to fetch FCM Token...'); // Add this to see if the function starts
    try {
      String? token = await _firebaseMessaging.getToken();
      if (token != null) {
        log('FCM Token: $token');
        if (AuthRepository.instance.authUser != null) {
          await _userRepository.addFcmToken(token);
        }
        return token;
      } else {
        log('FCM Token is null');
      }
    } catch (e) {
      log('Failed to get FCM token: $e'); // This will catch network/permission errors
    }
    return null;
  }
  void _handleMessageClick(RemoteMessage message) {
    // Check for a 'type' or 'orderId' in your data payload
    if (message.data['type'] == 'NEW_ORDER') {
      String orderId = message.data['orderId'];
      // Use Get.toNamed with the route you've defined in router.dart
      Get.toNamed('/orderDetails', arguments: orderId);
    }
  }

  /// Listen to token refresh
  void onTokenRefresh() {
    _firebaseMessaging.onTokenRefresh.listen((newToken) async {
      log('FCM Token Refreshed: $newToken');
      if (AuthRepository.instance.authUser != null) {
        await _userRepository.addFcmToken(newToken);
      }
    });
  }
}
