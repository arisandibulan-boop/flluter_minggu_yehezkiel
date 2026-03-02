// import 'package:flutter/material.dart'; // Import Flutter Material package
// import 'package:firebase_core/firebase_core.dart'; // Import Firebase Core untuk inisialisasi Firebase
// import 'package:firebase_auth/firebase_auth.dart'; // Import Firebase Auth untuk autentikasi
// import 'firebase_options.dart'; // Import konfigurasi Firebase yang dihasilkan oleh FlutterFire CLI
// import 'screen/dashboard.dart'; // Import layar dashboard setelah login
// import 'screen/login screen.dart'; // Import layar login

// Future<void> main() async {
//   // Pastikan Flutter binding sudah diinisialisasi sebelum menggunakan Firebase
//   WidgetsFlutterBinding.ensureInitialized();

//   // Inisialisasi Firebase dengan opsi yang sesuai untuk platform saat ini
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Firebase Auth', // Judul aplikasi
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF0175C2),
//           brightness: Brightness.light,
//         ),
//         useMaterial3: true,
//         inputDecorationTheme: InputDecorationTheme(
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), 
//           filled: true,
//           fillColor: Colors.grey.shade50,
//         ),
//       ),
//       // Gunakan StreamBuilder untuk memantau status autentikasi secara real-time
//       home: StreamBuilder<User?>(
//         stream: FirebaseAuth.instance.authStateChanges(),
//         builder: (context, snapshot) {
//           // Tampilkan loading indicator saat menunggu status autentikasi
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Scaffold(
//               body: Center(child: CircularProgressIndicator()),
//             );
//           }
//           // Jika sudah login → tampilkan halaman Dashboard

//           if (snapshot.hasData) {
//             return const DashboardScreen();
//           }
//           // Jika belum login → tampilkan halaman Login

//           return const LoginScreen();
//         },
//       ),
//     );
//   }
// }
