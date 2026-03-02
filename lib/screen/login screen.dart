// // ignore_for_file: deprecated_member_use

// import 'package:flutter/material.dart'; // Import Flutter Material package
// import '../services/auth_service.dart'; // Import AuthService untuk autentikasi
// import 'register_screen.dart';

// class LoginScreen extends StatefulWidget {
//   // LoginScreen sebagai StatefulWidget karena ada form dan state loading
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   // GlobalKey untuk validasi form
//   final _formKey = GlobalKey<FormState>();

//   // TextEditingController untuk mengelola input email dan password
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();

//   // State untuk loading dan toggle visibility password
//   bool _isLoading = false;
//   bool _obscurePassword = true;

//   final _authService =
//       AuthService(); // Instance AuthService untuk memanggil metode autentikasi

//   @override
//   void dispose() {
//     // Dispose controller saat widget dihapus untuk mencegah memory leak
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   // Fungsi untuk menangani proses login
//   Future<void> _handleLogin() async {
//     // Validasi form sebelum melanjutkan
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => _isLoading = true);

//     try {
//       await _authService.login(
//         email: _emailController.text,
//         password: _passwordController.text,
//       );
//       // Jika login berhasil, StreamBuilder di main.dart akan otomatis menavigasi ke Dashboard
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(e.toString()),
//             backgroundColor: Colors.red.shade700,
//             behavior: SnackBarBehavior.floating,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),
//         );
//       }
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // image dan welcome text
//                 Container(
//                   width: 90,
//                   height: 90,
//                   decoration: BoxDecoration(
//                     color: theme.colorScheme.primary,
//                     borderRadius: BorderRadius.circular(20),
//                     boxShadow: [
//                       BoxShadow(
//                         color: theme.colorScheme.primary.withOpacity(0.3),
//                         blurRadius: 20,
//                         offset: const Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: Image.asset(
//                     // Pastikan path ini sesuai dengan yang ada di pubspec.yaml
//                     'assets/images/foto3.jpg', // Ganti dengan path gambar yang sesuai
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 const SizedBox(height: 24),
//                 Text(
//                   'Selamat Datang!', // Judul utama
//                   style: theme.textTheme.headlineMedium?.copyWith(
//                     fontWeight: FontWeight.bold,
//                     color: const Color(0xFF1A1A2E),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   'Login untuk melanjutkan', // Subjudul
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: Colors.grey.shade600,
//                   ),
//                 ),
//                 const SizedBox(height: 40),

//                 // card form login
//                 Card(
//                   elevation: 0,
//                   color: Colors.white,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(20),
//                     side: BorderSide(color: Colors.grey.shade200),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(24),
//                     child: Form(
//                       key: _formKey,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.stretch,
//                         children: [
//                           // email field
//                           TextFormField(
//                             controller: _emailController,
//                             keyboardType: TextInputType.emailAddress,
//                             textInputAction: TextInputAction.next,
//                             decoration: const InputDecoration(
//                               labelText: 'Email',
//                               hintText: 'contoh@email.com',
//                               prefixIcon: Icon(Icons.email_outlined),
//                             ),
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return 'Email tidak boleh kosong';
//                               }
//                               if (!RegExp(
//                                 r'^[\w-]+@[\w-]+\.[\w-]+$', // Regex sederhana untuk validasi email
//                               ).hasMatch(value)) {
//                                 return 'Format email tidak valid';
//                               }
//                               return null;
//                             },
//                           ),
//                           const SizedBox(height: 16),

//                           // password field dengan toggle visibility
//                           TextFormField(
//                             controller: _passwordController,
//                             obscureText: _obscurePassword,
//                             textInputAction: TextInputAction.done,
//                             onFieldSubmitted: (_) => _handleLogin(),
//                             decoration: InputDecoration(
//                               labelText: 'Password',
//                               hintText: 'Masukkan password',
//                               prefixIcon: const Icon(Icons.lock_outline),
//                               suffixIcon: IconButton(
//                                 icon: Icon(
//                                   _obscurePassword
//                                       ? Icons.visibility_off_outlined
//                                       : Icons.visibility_outlined,
//                                 ),
//                                 onPressed: () => setState(
//                                   // Toggle visibility password
//                                   () => _obscurePassword = !_obscurePassword,
//                                 ),
//                               ),
//                             ),
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 // Validasi password tidak boleh kosong
//                                 return 'Password tidak boleh kosong';
//                               }
//                               if (value.length < 6) {
//                                 // Validasi password minimal 6 karakter
//                                 return 'Password minimal 6 karakter';
//                               }
//                               return null; // Validasi berhasil
//                             },
//                           ),
//                           const SizedBox(height: 8),

//                           // lupa password link
//                           Align(
//                             alignment: Alignment.centerRight,
//                             child: TextButton(
//                               onPressed: () {
//                                 // Implementasi lupa password bisa menggunakan showDialog untuk memasukkan email dan memanggil _authService.resetPassword(email)
//                               },
//                               child: const Text('Lupa Password?'),
//                             ),
//                           ),
//                           const SizedBox(height: 16),

//                           // login button dengan loading state
//                           FilledButton(
//                             onPressed: _isLoading ? null : _handleLogin,
//                             style: FilledButton.styleFrom(
//                               padding: const EdgeInsets.symmetric(vertical: 16),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                             ),
//                             child: _isLoading
//                                 ? const SizedBox(
//                                     width: 20,
//                                     height: 20,
//                                     child: CircularProgressIndicator(
//                                       strokeWidth: 2,
//                                       color: Colors.white,
//                                     ),
//                                   )
//                                 : const Text(
//                                     'Login',
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 24),

//                 // register link untuk pengguna baru
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       'Belum punya akun? ',
//                       style: TextStyle(color: Colors.grey.shade600),
//                     ),
//                     TextButton(
//                       onPressed: () => Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => const RegisterScreen(),
//                         ),
//                       ),
//                       child: const Text(
//                         'Daftar Sekarang',
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
