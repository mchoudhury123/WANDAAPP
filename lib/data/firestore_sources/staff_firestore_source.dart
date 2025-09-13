import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../models/staff_model.dart';
import '../../core/utils/error_utils.dart';

class StaffFirestoreSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get staff document by user ID
  Future<StaffModel?> getStaffById(String staffId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.staffCollection)
          .doc(staffId)
          .get();

      if (!doc.exists) {
        return null;
      }

      final data = doc.data()!;
      
      // Ensure required fields have default values
      final jsonData = {
        'id': doc.id,
        'role': data['role'] ?? 'staff',
        'active': data['active'] ?? true,
        'defaultWorksiteId': data['defaultWorksiteId'],
        'displayName': data['displayName'],
        'firstName': data['firstName'],
        'lastName': data['lastName'],
        'email': data['email'],
        'phone': data['phone'],
        'createdAt': data['createdAt'],
        'updatedAt': data['updatedAt'],
      };
      
      return StaffModel.fromJson(jsonData);
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get staff document by email
  Future<StaffModel?> getStaffByEmail(String email) async {
    try {
      print('🔍 Querying Firestore for email: $email');
      print('📂 Collection: ${AppConstants.staffCollection}');
      
      final querySnapshot = await _firestore
          .collection(AppConstants.staffCollection)
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      print('📊 Query returned ${querySnapshot.docs.length} documents');

      if (querySnapshot.docs.isEmpty) {
        print('❌ No documents found for email: $email');
        return null;
      }

      final doc = querySnapshot.docs.first;
      final data = doc.data();
      
      print('📄 Document data: $data');
      
      // Ensure required fields have default values
      final jsonData = {
        'id': doc.id,
        'role': data['role'] ?? 'staff',
        'active': data['active'] ?? true,
        'defaultWorksiteId': data['defaultWorksiteId'],
        'displayName': data['displayName'],
        'firstName': data['firstName'],
        'lastName': data['lastName'],
        'email': data['email'],
        'phone': data['phone'],
        'createdAt': data['createdAt'],
        'updatedAt': data['updatedAt'],
      };
      
      print('✅ Successfully created StaffModel from data');
      return StaffModel.fromJson(jsonData);
    } catch (e) {
      print('💥 Firestore error: $e');
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get raw staff data by email (including password field)
  Future<Map<String, dynamic>?> getRawStaffByEmail(String email) async {
    try {
      print('🔍 Querying Firestore for raw data with email: $email');
      
      final querySnapshot = await _firestore
          .collection(AppConstants.staffCollection)
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        print('❌ No documents found for email: $email');
        return null;
      }

      final doc = querySnapshot.docs.first;
      final data = doc.data();
      
      // Return the raw data including the password field
      return {
        'id': doc.id,
        ...data,
      };
    } catch (e) {
      print('💥 Firestore error getting raw data: $e');
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get current authenticated staff (mock implementation)
  Future<StaffModel?> getCurrentStaff() async {
    // For now, return mock staff data
    // In production, this would get the authenticated user from Firebase Auth
    return StaffModel(
      id: 'mock-staff-id',
      role: 'staff',
      active: true,
      defaultWorksiteId: 'mock-worksite-id',
      displayName: 'John Doe',
      email: 'staff@example.com',
      phone: '+974 1234 5678',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  /// Update staff document
  Future<void> updateStaff(String staffId, Map<String, dynamic> data) async {
    try {
      await _firestore
          .collection(AppConstants.staffCollection)
          .doc(staffId)
          .update({
        ...data,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Stream staff document changes
  Stream<StaffModel?> streamStaffById(String staffId) {
    return _firestore
        .collection(AppConstants.staffCollection)
        .doc(staffId)
        .snapshots()
        .map((doc) {
      if (!doc.exists) {
        return null;
      }

      return StaffModel.fromJson({
        'id': doc.id,
        ...doc.data()!,
      });
    });
  }

  /// Stream current authenticated staff (mock implementation)
  Stream<StaffModel?> streamCurrentStaff() {
    // For now, return mock staff data stream
    // In production, this would stream the authenticated user from Firebase Auth
    return Stream.value(StaffModel(
      id: 'mock-staff-id',
      role: 'staff',
      active: true,
      defaultWorksiteId: 'mock-worksite-id',
      displayName: 'John Doe',
      email: 'staff@example.com',
      phone: '+974 1234 5678',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ));
  }

  /// Validate staff access - now allows anyone in staff collection
  Future<bool> validateStaffAccess(String staffId) async {
    try {
      final staff = await getStaffById(staffId);
      // Allow anyone who exists in the staff collection
      return staff != null;
    } catch (e) {
      return false;
    }
  }
}