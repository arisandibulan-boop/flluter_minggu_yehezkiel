import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> updateProfileImage(String imageUrl) async {

    String uid = _auth.currentUser!.uid;

    await _db.collection('users').doc(uid).update({
      'photoUrl': imageUrl
    });
  }
}