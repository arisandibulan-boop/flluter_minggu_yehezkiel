import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dapatkan user yang sedang login dari FirebaseAuth dan instance AuthService untuk menangani logout, serta theme untuk styling
    final User? user = FirebaseAuth.instance.currentUser;
    final authService = AuthService();
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      // AppBar dengan nama pengguna dan tombol logout
      appBar: AppBar(
        title: const Text(
          'Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_outlined,
            ), // Tombol notifikasi (belum ada fungsionalitas, hanya sebagai placeholder)
            onPressed: () {},
          ),
          PopupMenuButton( // Tombol menu untuk opsi logout
            icon: const CircleAvatar(
              backgroundColor: Colors.white24,
              child: Icon(Icons.person, color: Colors.white, size: 20),
            ),
            itemBuilder: (context) => [ // Daftar item menu, dalam hal ini hanya ada satu opsi yaitu Logout
              PopupMenuItem(
                child: const ListTile(
                  leading: Icon(Icons.logout, color: Colors.red),
                  title: Text('Logout'),
                  contentPadding: EdgeInsets.zero,
                ),
                onTap: () async {
                  await authService.logout();
                  // Setelah logout, StreamBuilder di main.dart akan otomatis mendeteksi perubahan status autentikasi dan mengarahkan kembali ke halaman login
                },
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER DENGAN NAMA PENGGUNA DAN STATUS VERIFIKASI
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary,
                    theme.colorScheme.primary.withBlue(255),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withValues(),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person, color: Colors.white, size: 32),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Selamat Datang!', // Salam pembuka untuk pengguna yang sudah login
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          user?.email ??
                              'User', // Tampilkan email pengguna sebagai nama (jika tersedia)
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow
                              .ellipsis, // Tambahkan elipsis jika email terlalu panjang untuk ditampilkan dalam satu baris
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '✓ Terverifikasi', // Tampilkan status verifikasi email 

                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Tambah ringkasan tugas atau informasi di dashboard
            const Text(
              'Ringkasan',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                _StatCard(
                  icon: Icons.task_alt, // Tambah ikon untuk total tugas
                  label: 'Total Tugas',
                  value: '12',
                  color: Colors.blue,
                ),
                const SizedBox(width: 12),
                _StatCard(
                  icon: Icons
                      .check_circle_outline, // Tambah ikon untuk tugas yang sudah selesai
                  label: 'Selesai',
                  value: '8',
                  color: Colors.green,
                ),
                const SizedBox(width: 12),
                _StatCard(
                  icon: Icons
                      .pending_actions, // Tambah ikon untuk tugas yang masih pending atau belum selesai
                  label: 'Pending',
                  value: '4',
                  color: Colors.orange,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Tambah informasi akun pengguna di dashboard
            const Text(
              'Informasi Akun',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 12),

            Card( // Tambah kartu informasi akun dengan detail email, user ID, dan status verifikasi email
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  _InfoTile(
                    icon: Icons.email_outlined, // Tambah ikon untuk informasi email
                    label: 'Email',
                    value:
                        user?.email ??
                        '-', // Tambah tampilan email pengguna
                  ),
                  const Divider(height: 1, indent: 56),
                  _InfoTile(
                    icon: Icons.badge_outlined,
                    label: 'User ID',
                    value:
                        user?.uid.substring(0, 16) ??
                        '-', // Tambah tampilan user ID dengan memotong UID yang panjang menjadi 16 karakter pertama untuk ditampilkan di dashboard
                  ),
                  const Divider(height: 1, indent: 56),
                  _InfoTile(
                    icon: Icons.verified_outlined,
                    label: 'Status Email',
                    value:
                        user?.emailVerified ==
                            true // Tambahkan tampilan status verifikasi email dengan ikon centang jika sudah terverifikasi, atau tanda seru jika belum terverifikasi
                        ? 'Terverifikasi'
                        : 'Belum Terverifikasi',
                    valueColor: user?.emailVerified == true
                        ? Colors.green
                        : Colors.orange,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Tambah tombol logout di dashboard
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () async => await authService
                    .logout(), // Tambah fungsi logout yang memanggil method logout dari AuthService untuk mengakhiri sesi pengguna saat ini, setelah logout StreamBuilder di main.dart akan otomatis mendeteksi perubahan status autentikasi dan mengarahkan kembali ke halaman login
                icon: const Icon(Icons.logout, color: Colors.red),
                label: const Text(
                  'Logout',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// Widget untuk menampilkan kartu statistik dengan ikon, label, nilai, dan warna yang sesuai (misalnya total tugas, tugas selesai, tugas pending)
class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label, value;
  final Color color;

//   const _StatCard({
//     required this.icon,
//     required this.label,
//     required this.value,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: color.withValues(),
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: color.withValues()),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Icon(icon, color: color, size: 24),
//             const SizedBox(height: 8),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: color,
//               ),
//             ),
//             Text(
//               label,
//               style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _InfoTile extends StatelessWidget {
//   // Widget untuk menampilkan informasi akun dengan ikon, label, dan nilai (misalnya email, user ID, status email)
//   final IconData icon;
//   final String label, value;
//   final Color? valueColor;

//   const _InfoTile({
//     // Konstruktor untuk widget informasi akun dengan parameter ikon, label, nilai, dan warna nilai (opsional)
//     required this.icon,
//     required this.label,
//     required this.value,
//     this.valueColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
//       title: Text(
//         label,
//         style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
//       ),
//       subtitle: Text(
//         value,
//         style: TextStyle(
//           fontWeight: FontWeight.w600,
//           color: valueColor ?? Colors.black87,
//         ),
//       ),
//     );
//   }
// }
