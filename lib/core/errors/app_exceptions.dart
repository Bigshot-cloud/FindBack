import 'package:firebase_auth/firebase_auth.dart';

/// Base class for all application-specific exceptions.
abstract class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, [this.code]);

  @override
  String toString() => message;
}

/// Exceptions related to Authentication.
class AuthException extends AppException {
  AuthException(super.message, [super.code]);

  factory AuthException.fromFirebaseException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return AuthException('No user found with this email.', e.code);
      case 'wrong-password':
        return AuthException('Incorrect password. Please try again.', e.code);
      case 'email-already-in-use':
        return AuthException('An account already exists with this email.', e.code);
      case 'invalid-email':
        return AuthException('The email address is invalid.', e.code);
      case 'weak-password':
        return AuthException('The password is too weak.', e.code);
      case 'user-disabled':
        return AuthException('This user account has been disabled.', e.code);
      case 'operation-not-allowed':
        return AuthException('Email/password accounts are not enabled.', e.code);
      case 'too-many-requests':
        return AuthException('Too many requests. Please try again later.', e.code);
      case 'network-request-failed':
        return AuthException('Please check your internet connection.', e.code);
      default:
        return AuthException(e.message ?? 'An unexpected authentication error occurred.', e.code);
    }
  }
}

/// Exceptions related to Firestore/Database operations.
class DatabaseException extends AppException {
  DatabaseException(super.message, [super.code]);

  factory DatabaseException.fromFirebaseException(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        return DatabaseException('You do not have permission to perform this action.', e.code);
      case 'not-found':
        return DatabaseException('The requested resource was not found.', e.code);
      case 'already-exists':
        return DatabaseException('The resource already exists.', e.code);
      case 'unavailable':
        return DatabaseException('The service is currently unavailable. Please try again later.', e.code);
      case 'deadline-exceeded':
        return DatabaseException('The request timed out. Please try again.', e.code);
      default:
        return DatabaseException(e.message ?? 'An error occurred while accessing the database.', e.code);
    }
  }
}

/// Exceptions related to Network/Connectivity.
class NetworkException extends AppException {
  NetworkException([super.message = 'Please check your internet connection.']);
}

/// Exceptions for unexpected errors.
class UnknownException extends AppException {
  UnknownException([super.message = 'An unexpected error occurred. Please try again.']);
}

/// Utility class to map any object to an AppException.
class ExceptionHandler {
  static AppException handle(dynamic error) {
    if (error is FirebaseAuthException) {
      return AuthException.fromFirebaseException(error);
    } else if (error is FirebaseException) {
      return DatabaseException.fromFirebaseException(error);
    } else if (error is AppException) {
      return error;
    } else {
      return UnknownException();
    }
  }
}
