import 'package:firebase_storage/firebase_storage.dart'; // Import Firebase Storage untuk mengelola penyimpanan file di Firebase
import 'package:image_picker/image_picker.dart'; // Import Image Picker untuk memilih gambar dari galeri atau kamera

class StorageService { // Kelas untuk mengelola penyimpanan file di Firebase Storage
  Future<String?> uploadFoto() async {
    final picker = ImagePicker();
    final pickedFile =
        await picker.pickImage(source: ImageSource.gallery); // Gunakan Image Picker untuk memilih gambar dari galeri, bisa juga menggunakan ImageSource.camera untuk mengambil foto langsung dari kamera

    if (pickedFile == null) return null; // Jika tidak ada file yang dipilih, kembalikan null

    final bytes = await pickedFile.readAsBytes(); // Baca file yang dipilih sebagai bytes untuk diunggah ke Firebase Storage

    String fileName =
        DateTime.now().millisecondsSinceEpoch.toString(); // Buat nama file unik berdasarkan timestamp saat ini untuk menghindari konflik nama file di Firebase Storage

    final ref = FirebaseStorage.instance
        .ref('profile_images/$fileName.jpg'); // Buat referensi ke lokasi penyimpanan di Firebase Storage, dalam folder "profile_images" dengan nama file yang sudah dibuat

    await ref.putData(bytes); // Unggah data file ke Firebase Storage menggunakan metode putData

    return await ref.getDownloadURL();
  }
} // Setelah file berhasil diunggah, dapatkan URL unduhan dari Firebase Storage dan kembalikan sebagai hasil fungsi uploadFoto, yang nantinya bisa disimpan di Firestore sebagai bagian dari data pengguna untuk menampilkan foto profil pengguna di aplikasi