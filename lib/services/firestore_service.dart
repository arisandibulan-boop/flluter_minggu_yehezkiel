import 'package:cloud_firestore/cloud_firestore.dart'; 
import '../models/user_model.dart';

class FirestoreService { // Kelas untuk mengelola operasi Firestore, seperti menyimpan data pengguna
  final _db = FirebaseFirestore.instance;

  Future<void> saveUser(UserModel user) async { // Fungsi untuk menyimpan data pengguna ke Firestore, menerima objek UserModel sebagai parameter
    await _db.collection('users').doc(user.uid).set(user.toMap());
  }
}