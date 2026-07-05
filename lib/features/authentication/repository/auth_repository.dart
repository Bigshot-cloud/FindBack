import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthRepository {
  final AuthService _authService;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  AuthRepository(this._authService);

  Stream<User?> get authStateChanges => _authService.authStateChanges;

  Future<UserModel?> login(String email, String password) async {
    final credential = await _authService.signInWithEmail(email, password);
    if (credential.user != null) {
      return await getUserData(credential.user!.uid);
    }
    return null;
  }

  Future<UserModel?> register(String email, String password, String name) async {
    final credential = await _authService.signUpWithEmail(email, password);
    if (credential.user != null) {
      final userModel = UserModel(
        id: credential.user!.uid,
        name: name,
        email: email,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      await saveUserData(userModel);
      return userModel;
    }
    return null;
  }

  Future<UserModel?> signInWithGoogle() async {
    final credential = await _authService.signInWithGoogle();
    if (credential != null && credential.user != null) {
      final user = credential.user!;
      final existingUser = await getUserData(user.uid);
      
      if (existingUser == null) {
        final newUser = UserModel(
          id: user.uid,
          name: user.displayName ?? 'User',
          email: user.email ?? '',
          profileImageUrl: user.photoURL,
          phoneNumber: user.phoneNumber,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        await saveUserData(newUser);
        return newUser;
      }
      return existingUser;
    }
    return null;
  }

  Future<void> saveUserData(UserModel user) async {
    await _firestore.collection('users').doc(user.id).set(user.toMap(), SetOptions(merge: true));
  }

  Future<UserModel?> getUserData(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists && doc.data() != null) {
      return UserModel.fromMap(doc.data()!);
    }
    return null;
  }

  Future<void> logout() => _authService.signOut();

  Future<void> resetPassword(String email) => _authService.sendPasswordResetEmail(email);
}
