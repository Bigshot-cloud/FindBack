import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';
import '../models/profile_model.dart';
import '../repository/profile_repository.dart';

class ProfileService implements ProfileRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  @override
  Future<ProfileModel?> getProfile(String userId) async {
    final doc = await _firestore.collection('users').doc(userId).get();
    if (doc.exists) {
      return ProfileModel.fromMap(doc.data()!);
    }
    return null;
  }

  @override
  Future<void> updateProfile(ProfileModel profile) async {
    await _firestore.collection('users').doc(profile.id).update(profile.toMap());
  }

  @override
  Future<void> uploadProfileImage(String userId, String filePath) async {
    final file = File(filePath);
    final ref = _storage.ref().child('profile_images').child('$userId.jpg');
    await ref.putFile(file);
    final url = await ref.getDownloadURL();
    await _firestore.collection('users').doc(userId).update({'profileImageUrl': url});
  }

  @override
  Future<void> submitVerification(String userId, String documentType, String filePath) async {
    final file = File(filePath);
    final ref = _storage.ref().child('verifications').child('${userId}_$documentType.jpg');
    await ref.putFile(file);
    final url = await ref.getDownloadURL();
    
    await _firestore.collection('verifications').doc(userId).set({
      'userId': userId,
      'documentType': documentType,
      'documentUrl': url,
      'status': 'pending',
      'submittedAt': FieldValue.serverTimestamp(),
    });
  }
}
