import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:latihan_flutter_minggu/firebase_options.dart';

 // Tambah import untuk flutter_local_notifications
final FirebaseMessaging _messaging = FirebaseMessaging.instance;
final FlutterLocalNotificationsPlugin _localNotif =
    FlutterLocalNotificationsPlugin();

const String _channelId = 'high_importance_channel';
const String _channelName = 'High Importance Notifications';

// Tambah handler untuk notifikasi saat aplikasi di background

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}


// Tambah class FCMService untuk mengelola semua logika terkait notifikasi
class FCMService {
  Future<void> init() async {

    // TAMBAHAN: register background handler
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // Tambah Minta izin notifikasi
    await _requestPermission();

    // Tambah setup untuk flutter_local_notifications
    await _setupLocalNotifications();

    // Tambah Subscribe ke topic broadcast
    await _messaging.subscribeToTopic('all_users');

    // Tambah listener untuk pesan saat app foreground
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Tambah listener untuk pesan saat app background (notif diklik)
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpened);

    // Tambah cek jika aplikasi dibuka dari notifikasi
    final initial = await _messaging.getInitialMessage();
    if (initial != null) _handleMessageOpened(initial);
  }

//   // Tambah fungsi untuk meminta izin notifikasi
//   Future<void> _requestPermission() async {
//     final settings = await _messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//       provisional: false,
//     );
//     debugPrint('Auth status: ${settings.authorizationStatus}');
//   }

//   // Tambah setup untuk flutter_local_notifications
//   Future<void> _setupLocalNotifications() async {
//     const androidSettings = AndroidInitializationSettings(
//       '@drawable/ic_notification',
//     );
//     const iosSettings = DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//     );
//     await _localNotif.initialize(
//       const InitializationSettings(android: androidSettings, iOS: iosSettings),
//     );

//     const channel = AndroidNotificationChannel(
//       _channelId,
//       _channelName,
//       importance: Importance.max,
//       playSound: true,
//     );

//     await _localNotif
//         .resolvePlatformSpecificImplementation<
//           AndroidFlutterLocalNotificationsPlugin
//         >()
//         ?.createNotificationChannel(channel);
//   }

//   // TAMBAHAN: handler untuk pesan saat app foreground
//   void _handleForegroundMessage(RemoteMessage message) {
//     final notif = message.notification;
//     if (notif == null) return;

//     _localNotif.show(
//       notif.hashCode,
//       notif.title,
//       notif.body,
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           _channelId,
//           _channelName,
//           importance: Importance.max,
//           priority: Priority.high,
//         ),
//       ),
//     );
//   }

//   // TAMBAHAN: handler saat notif diklik
//   void _handleMessageOpened(RemoteMessage message) {
//     debugPrint('Notification clicked!');
//   }
// }
