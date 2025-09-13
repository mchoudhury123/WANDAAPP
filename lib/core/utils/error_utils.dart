import 'package:cloud_firestore/cloud_firestore.dart';

class AppError {
  final String message;
  final String? code;
  final dynamic originalError;

  const AppError({
    required this.message,
    this.code,
    this.originalError,
  });

  @override
  String toString() => message;
}

class ErrorUtils {
  /// Convert authentication exceptions to user-friendly messages
  static AppError handleAuthException(dynamic e) {
    if (e is String) {
      switch (e) {
        case 'user-not-found':
          return const AppError(message: 'No user found with this email address');
        case 'wrong-password':
          return const AppError(message: 'Incorrect password');
        case 'email-already-in-use':
          return const AppError(message: 'An account already exists with this email');
        case 'weak-password':
          return const AppError(message: 'Password is too weak');
        case 'invalid-email':
          return const AppError(message: 'Invalid email address');
        case 'user-disabled':
          return const AppError(message: 'This account has been disabled');
        case 'too-many-requests':
          return const AppError(message: 'Too many attempts. Please try again later');
        case 'operation-not-allowed':
          return const AppError(message: 'This operation is not allowed');
        case 'requires-recent-login':
          return const AppError(message: 'Please log in again to continue');
        default:
          return AppError(message: 'Authentication failed: $e');
      }
    }
    
    return AppError(message: 'Authentication failed: ${e.toString()}');
  }

  /// Convert Firestore exceptions to user-friendly messages
  static AppError handleFirestoreException(dynamic e) {
    if (e is FirebaseException && e.plugin == 'cloud_firestore') {
      switch (e.code) {
        case 'permission-denied':
          return const AppError(message: 'You do not have permission to access this data');
        case 'not-found':
          return const AppError(message: 'Requested data not found');
        case 'already-exists':
          return const AppError(message: 'This data already exists');
        case 'resource-exhausted':
          return const AppError(message: 'Service temporarily unavailable. Please try again');
        case 'failed-precondition':
          return const AppError(message: 'Operation failed due to invalid conditions');
        case 'aborted':
          return const AppError(message: 'Operation was aborted. Please try again');
        case 'out-of-range':
          return const AppError(message: 'Request is out of valid range');
        case 'unimplemented':
          return const AppError(message: 'This feature is not yet implemented');
        case 'internal':
          return const AppError(message: 'Internal server error. Please try again');
        case 'unavailable':
          return const AppError(message: 'Service is currently unavailable');
        case 'data-loss':
          return const AppError(message: 'Data loss occurred. Please contact support');
        case 'unauthenticated':
          return const AppError(message: 'Please log in to continue');
        default:
          return AppError(message: 'Database error: ${e.message}');
      }
    }
    return AppError(message: 'An unexpected database error occurred: ${e.toString()}');
  }

  /// Convert generic exceptions to user-friendly messages
  static AppError handleGenericException(dynamic error) {
    if (error is String) {
      return AppError(message: error);
    }
    
    if (error is Exception) {
      return AppError(message: error.toString());
    }
    
    return const AppError(message: 'An unexpected error occurred');
  }

  /// Check if error is network related
  static bool isNetworkError(dynamic error) {
    final message = error.toString().toLowerCase();
    return message.contains('network') ||
           message.contains('connection') ||
           message.contains('timeout') ||
           message.contains('unreachable');
  }

  /// Get user-friendly error message for network issues
  static AppError getNetworkError() {
    return const AppError(
      message: 'Network connection error. Please check your internet connection and try again.',
    );
  }
}