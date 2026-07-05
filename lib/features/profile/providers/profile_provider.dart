import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/errors/app_exceptions.dart';
import '../../../core/services/firebase_service.dart';
import '../../authentication/providers/auth_state_provider.dart';
import '../models/profile_model.dart';
import '../services/profile_service.dart';

final profileServiceProvider = Provider((ref) => ProfileService());

final profileProvider = StateNotifierProvider<ProfileNotifier, AsyncValue<ProfileModel?>>((ref) {
  return ProfileNotifier(ref);
});

class ProfileNotifier extends StateNotifier<AsyncValue<ProfileModel?>> {
  final Ref ref;
  ProfileNotifier(this.ref) : super(const AsyncLoading()) {
    // Automatically listen to auth state changes within the notifier
    _listenToAuth();
  }

  void _listenToAuth() {
    ref.listen(authStateProvider, (previous, next) {
      final user = next.value;
      if (user != null) {
        fetchProfile(user.uid);
      } else {
        state = const AsyncData(null);
      }
    }, fireImmediately: true);
  }

  Future<void> fetchProfile(String userId) async {
    // If we're already loading or have data for this user, skip
    if (state.value?.id == userId && !state.isLoading) return;

    state = const AsyncLoading();
    try {
      final profile = await ref.read(profileServiceProvider).getProfile(userId);
      state = AsyncData(profile);
    } catch (e, stack) {
      state = AsyncError(ExceptionHandler.handle(e).message, stack);
    }
  }

  Future<void> updateProfile(ProfileModel profile) async {
    try {
      await ref.read(profileServiceProvider).updateProfile(profile);
      state = AsyncData(profile);
    } catch (e, stack) {
      state = AsyncError(ExceptionHandler.handle(e).message, stack);
    }
  }

  Future<void> uploadAvatar(String userId, String filePath) async {
    try {
      final url = await ref.read(firebaseServiceProvider).uploadFile(
        'profile_images/$userId.jpg',
        File(filePath),
      );
      
      final currentProfile = state.value;
      if (currentProfile != null) {
        final updatedProfile = currentProfile.copyWith(profileImageUrl: url);
        await updateProfile(updatedProfile);
      }
    } catch (e, stack) {
      state = AsyncError(ExceptionHandler.handle(e).message, stack);
    }
  }
}
