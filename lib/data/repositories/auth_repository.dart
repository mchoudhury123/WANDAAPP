import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../firestore_sources/staff_firestore_source.dart';
import '../models/staff_model.dart';
import '../../core/utils/error_utils.dart';

class AuthRepository {
  final StaffFirestoreSource _staffSource = StaffFirestoreSource();
  String? _currentUserId;
  StaffModel? _currentStaff;

  /// Sign in with email and password
  Future<StaffModel> signInWithEmailAndPassword(String email, String password) async {
    try {
      print('🔐 Attempting to sign in with email: $email');
      
      // Check if user exists in staff collection by email
      print('📡 Searching for staff with email: $email');
      final staff = await _staffSource.getStaffByEmail(email);
      
      if (staff == null) {
        print('❌ No staff member found with email: $email');
        throw const AppError(message: 'No staff member found with this email address');
      }

      print('✅ Staff member found: ${staff.firstName} ${staff.lastName}');
      
      // Get the raw staff data to access the password field
      final rawStaffData = await _staffSource.getRawStaffByEmail(email);
      if (rawStaffData == null) {
        print('❌ Could not retrieve staff data for password verification');
        throw const AppError(message: 'Unable to verify credentials');
      }
      
      // Check if the password matches the one stored in Firestore
      final storedPassword = rawStaffData['password'] as String?;
      if (storedPassword == null || storedPassword != password) {
        print('❌ Password mismatch for user: $email');
        throw const AppError(message: 'Incorrect password');
      }
      
      print('✅ Password verified successfully');
      _currentUserId = staff.id;
      _currentStaff = staff;

      print('🎉 Sign in successful for: ${staff.email}');
      return staff;
    } catch (e) {
      print('💥 Sign in error: $e');
      if (e is AppError) rethrow;
      throw ErrorUtils.handleGenericException(e);
    }
  }

  /// Sign out
  Future<void> signOut() async {
    try {
      _currentUserId = null;
      _currentStaff = null;
    } catch (e) {
      throw ErrorUtils.handleGenericException(e);
    }
  }

  /// Get current authenticated staff
  Future<StaffModel?> getCurrentStaff() async {
    try {
      if (_currentUserId == null) return null;
      return _currentStaff;
    } catch (e) {
      return null;
    }
  }

  /// Stream current authenticated staff
  Stream<StaffModel?> streamCurrentStaff() {
    // Mock stream - in production, this would use Firebase Auth state changes
    return Stream.value(_currentStaff);
  }

  /// Check if user is authenticated
  bool get isAuthenticated => _currentUserId != null;

  /// Get current user ID
  String? get currentUserId => _currentUserId;
}

// Provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

// Auth State Provider
final authStateProvider = StreamProvider<StaffModel?>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.streamCurrentStaff();
});