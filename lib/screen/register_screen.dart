// import 'package:flutter/material.dart';
// import '../services/auth_service.dart'; // Import layanan autentikasi untuk melakukan registrasi

// class RegisterScreen extends StatefulWidget {
//   // Layar untuk registrasi akun baru
//   const RegisterScreen({super.key}); // Konstruktor dengan key opsional

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState(); // Membuat state untuk RegisterScreen
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   // State untuk RegisterScreen yang akan menangani logika registrasi dan UI
//   final _formKey =
//       GlobalKey<FormState>(); // Key untuk form agar bisa melakukan validasi
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _confirmController = TextEditingController();
//   bool _isLoading = false;
//   bool _obscurePassword = true;

//   final _authService =
//       AuthService(); // Instance dari AuthService untuk melakukan operasi autentikasi seperti register

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     _confirmController.dispose();
//     super.dispose();
//   }

//   Future<void> _handleRegister() async {
//     // Fungsi untuk menangani proses registrasi ketika tombol register ditekan
//     if (!_formKey.currentState!.validate()) {
//       return; // Validasi form, jika tidak valid maka keluar dari fungsi
//     }
//     setState(
//       () => _isLoading = true,
//     ); // Set loading state menjadi true untuk menampilkan indikator loading pada tombol

//     try {
//       // Coba melakukan registrasi dengan memanggil metode register dari AuthService
//       await _authService.register(
//         email: _emailController.text,
//         password: _passwordController.text,
//       );
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text(
//               'Registrasi berhasil! Selamat datang',
//             ), // Pesan sukses ketika registrasi berhasil
//             backgroundColor: Colors.green,
//           ),
//         );
//         Navigator.pop(
//           context,
//         ); // Kembali ke layar login setelah registrasi berhasil, navigasi otomatis oleh StreamBuilder di main.dart
//       }
//     } catch (e) {
//       // Tangani error yang mungkin terjadi selama proses registrasi, seperti email sudah digunakan atau format email tidak valid
//       if (mounted) {
//         // Pastikan widget masih terpasang sebelum menampilkan SnackBar
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(e.toString()),
//             backgroundColor: Colors.red.shade700,
//           ),
//         );
//       }
//     } finally {
//       // Set loading state menjadi false setelah proses selesai, baik berhasil maupun gagal
//       if (mounted) {
//         setState(
//           () => _isLoading = false,
//         ); // Pastikan widget masih terpasang sebelum memanggil setState untuk menghindari error jika widget sudah tidak ada (misalnya sudah navigasi keluar)
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         title: const Text(
//           'Buat Akun Baru',
//         ), // Judul app bar untuk layar registrasi
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24),
//           child: Card(
//             elevation: 0,
//             color: Colors.white,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//               side: BorderSide(color: Colors.grey.shade200),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(24),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     // Email Field dengan validasi tidak boleh kosong dan format email yang benar
//                     TextFormField(
//                       controller: _emailController,
//                       keyboardType: TextInputType.emailAddress,
//                       decoration: const InputDecoration(
//                         labelText: 'Email',
//                         prefixIcon: Icon(Icons.email_outlined),
//                       ),
//                       validator: (v) => (v == null || v.isEmpty)
//                           ? 'Email wajib diisi'
//                           : null, // Validasi email tidak boleh kosong
//                     ),
//                     const SizedBox(height: 16),

//                     // Password Field dengan fitur show/hide password
//                     TextFormField(
//                       controller: _passwordController,
//                       obscureText: _obscurePassword,
//                       decoration: InputDecoration(
//                         labelText: 'Password',
//                         prefixIcon: const Icon(Icons.lock_outline),
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             _obscurePassword
//                                 ? Icons.visibility_off_outlined
//                                 : Icons.visibility_outlined,
//                           ),
//                           onPressed: () => setState(
//                             () => _obscurePassword = !_obscurePassword,
//                           ),
//                         ),
//                       ),
//                       validator: (v) {
//                         if (v == null || v.isEmpty) {
//                           return 'Password wajib diisi'; // Validasi password tidak boleh kosong
//                         }
//                         if (v.length < 6) {
//                           return 'Minimal 6 karakter'; // Validasi password minimal 6 karakter
//                         }
//                         return null;
//                       },
//                     ),
//                     const SizedBox(height: 16),

//                     // Confirm Password Field untuk memastikan pengguna memasukkan password yang sama dengan field password
//                     TextFormField(
//                       controller: _confirmController,
//                       obscureText: _obscurePassword,
//                       decoration: const InputDecoration(
//                         labelText: 'Konfirmasi Password',
//                         prefixIcon: Icon(Icons.lock_outline),
//                       ),
//                       validator: (v) {
//                         if (v != _passwordController.text) {
//                           return 'Password tidak cocok';
//                         }
//                         return null;
//                       },
//                     ),
//                     const SizedBox(height: 24),

//                     // Tombol register dengan state loading yang menampilkan CircularProgressIndicator saat proses registrasi sedang berlangsung
//                     FilledButton(
//                       onPressed: _isLoading ? null : _handleRegister,
//                       style: FilledButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       child:
//                           _isLoading // Tampilkan indikator loading saat proses registrasi sedang berlangsung, jika tidak tampilkan teks "Daftar Sekarang"
//                           ? const SizedBox(
//                               width: 20,
//                               height: 20,
//                               child: CircularProgressIndicator(
//                                 strokeWidth: 2,
//                                 color: Colors.white,
//                               ),
//                             )
//                           : const Text(
//                               'Daftar Sekarang',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
