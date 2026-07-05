import '../models/profile_model.dart';

abstract class ProfileRepository {
  Future<ProfileModel?> getProfile(String userId);
  Future<void> updateProfile(ProfileModel profile);
  Future<void> uploadProfileImage(String userId, String filePath);
  Future<void> submitVerification(String userId, String documentType, String filePath);
}
