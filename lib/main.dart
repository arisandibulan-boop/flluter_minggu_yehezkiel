import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'firebase_options.dart';
import 'screen/dashboard.dart';
import 'screen/login screen.dart';

// Handler untuk notifikasi saat aplikasi di background
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint("Background message: ${message.messageId}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Daftarkan background handler
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(const MyApp());
}

// TAMBAHAN 1 
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    initFCM();
  }

  // Inisialisasi Firebase Cloud Messaging
  Future<void> initFCM() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // meminta izin notifikasi
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    debugPrint('Permission: ${settings.authorizationStatus}');

    // ambil token device
    String? token = await messaging.getToken();

    debugPrint("FCM Token: $token");

    // notifikasi saat aplikasi terbuka
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint("Notifikasi diterima");
      debugPrint(message.notification?.title);
      debugPrint(message.notification?.body);
    });

    // TAMBAHAN 2 

    // notif diklik saat app background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleMessageOpened(message);
    });

    // notif diklik saat app terminated
    RemoteMessage? initialMessage = await FirebaseMessaging.instance
        .getInitialMessage();

    if (initialMessage != null) {
      _handleMessageOpened(initialMessage);
    }
  }

  // TAMBAHAN 3 
  void _handleMessageOpened(RemoteMessage message) {
    final screen = message.data['screen'];

    if (screen == null) return;

    switch (screen) {
      case 'dashboard':
        navigatorKey.currentState?.push(
          MaterialPageRoute(builder: (_) => const DashboardScreen()),
        );
        break;

      case 'login':
        navigatorKey.currentState?.push(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
        break;

      default:
        debugPrint("Unknown screen: $screen");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey, // tambahkan navigatorKey di MaterialApp
      title: 'Flutter Firebase Auth',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0175C2),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey.shade50,
        ),
      ),

      /// cek status login
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          /// jika login → dashboard
          if (snapshot.hasData) {
            return const DashboardScreen();
          }

          /// jika belum login
          return const LoginScreen();
        },
      ),
    );
  }
}
