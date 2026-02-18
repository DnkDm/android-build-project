// // lib/core/notifications/notify.dart
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class Notify {
//   static final FlutterLocalNotificationsPlugin plugin =
//       FlutterLocalNotificationsPlugin();

//   static Future<void> init() async {
//     const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const iosInit = DarwinInitializationSettings(
//       requestAlertPermission: false,
//       requestBadgePermission: false,
//       requestSoundPermission: false,
//     );
//     const initSettings = InitializationSettings(
//       android: androidInit,
//       iOS: iosInit,
//     );

//     await plugin.initialize(initSettings);
//   }

//   static Future<bool> requestPermission() async {
//     // iOS/macOS
//     final ios =
//         plugin
//             .resolvePlatformSpecificImplementation<
//               IOSFlutterLocalNotificationsPlugin
//             >();
//     final mac =
//         plugin
//             .resolvePlatformSpecificImplementation<
//               MacOSFlutterLocalNotificationsPlugin
//             >();
//     final grantedIOS =
//         await ios?.requestPermissions(alert: true, badge: true, sound: true) ??
//         true;
//     final grantedMac =
//         await mac?.requestPermissions(alert: true, badge: true, sound: true) ??
//         true;
//     // Android 13+ (Tiramisu) — permission is handled automatically by plugin >= 15, else add check here
//     return grantedIOS && grantedMac;
//   }

//   static Future<void> showTest() async {
//     const android = AndroidNotificationDetails(
//       'demo_channel',
//       'General',
//       channelDescription: 'General notifications',
//       importance: Importance.defaultImportance,
//       priority: Priority.defaultPriority,
//     );
//     const ios = DarwinNotificationDetails();
//     await plugin.show(
//       1,
//       'Notifications enabled',
//       'We’ll keep you posted 👋',
//       const NotificationDetails(android: android, iOS: ios),
//     );
//   }
// }
