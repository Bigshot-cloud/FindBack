import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/helpers.dart';

class FirebaseService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseStorage storage = FirebaseStorage.instance;

  /// Uploads a file to Firebase Storage with production-ready validation.
  /// 
  /// [path] - The destination path in storage (e.g., 'profile_images/uid.jpg')
  /// [file] - The File object to upload
  Future<String> uploadFile(String path, File file) async {
    // 1. Validate file size (Production requirement)
    if (!AppHelpers.isFileSizeValid(file)) {
      throw Exception('File size exceeds the 5MB limit. Please choose a smaller image.');
    }

    try {
      final ref = storage.ref().child(path);
      
      // 2. Perform upload
      final uploadTask = await ref.putFile(
        file,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      // 3. Return the download URL
      return await uploadTask.ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to upload image: $e');
    }
  }

  // Global access point if needed, though providers are preferred
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();
}

final firebaseServiceProvider = Provider<FirebaseService>((ref) {
  return FirebaseService();
});
