import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authServiceProvider).authStateChanges.map((user) {
    debugPrint(
      "AUTH STATE CHANGED => ${user == null ? 'Not Logged In' : user.uid}",
    );
    return user;
  });
});

/// A simple provider to track if the minimum splash time has passed.
final isSplashFinishedProvider = StateProvider<bool>((ref) => false);
