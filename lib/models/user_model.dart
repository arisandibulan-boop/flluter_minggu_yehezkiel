class UserModel {
  // Tambah Model untuk menyimpan data pengguna
  final String uid;
  final String nama;
  final String email;
  final String fotoUrl;

  UserModel({
    // Tambah konstruktor untuk inisialisasi data pengguna
    required this.uid,
    required this.nama,
    required this.email,
    required this.fotoUrl,
  });

  Map<String, dynamic> toMap() {
    // Tambah metode untuk mengubah data pengguna menjadi Map agar bisa disimpan di Firestore
    return {
      'uid': uid,
      'nama': nama,
      'email': email,
      'foto_url': fotoUrl,
      'created_at': DateTime.now(),
    };
  }
}
