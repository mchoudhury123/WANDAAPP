import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../models/holiday_request_model.dart';
import '../../core/utils/error_utils.dart';

class HolidayRequestsFirestoreSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Create a new holiday request
  Future<String> createHolidayRequest(HolidayRequestModel request) async {
    try {
      final docRef = await _firestore
          .collection(AppConstants.holidayRequestsCollection)
          .add(request.toJson());

      return docRef.id;
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get holiday requests for a specific staff member
  Future<List<HolidayRequestModel>> getHolidayRequestsByStaffId(String staffId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.holidayRequestsCollection)
          .where('staffId', isEqualTo: staffId)
          .orderBy('startDate', descending: false)
          .get();

      return querySnapshot.docs.map((doc) {
        return HolidayRequestModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get pending holiday requests for a specific staff member
  Future<List<HolidayRequestModel>> getPendingHolidayRequestsByStaffId(String staffId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.holidayRequestsCollection)
          .where('staffId', isEqualTo: staffId)
          .where('status', isEqualTo: 'pending')
          .orderBy('startDate', descending: false)
          .get();

      return querySnapshot.docs.map((doc) {
        return HolidayRequestModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Update holiday request status
  Future<void> updateHolidayRequestStatus(
    String requestId,
    String status,
    String? managerNotes,
  ) async {
    try {
      await _firestore
          .collection(AppConstants.holidayRequestsCollection)
          .doc(requestId)
          .update({
        'status': status,
        'managerNotes': managerNotes,
        'updatedAt': Timestamp.now(),
      });
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Stream holiday requests for current authenticated staff
  Stream<List<HolidayRequestModel>> streamHolidayRequests(String staffId) {
    try {
      return _firestore
          .collection(AppConstants.holidayRequestsCollection)
          .where('staffId', isEqualTo: staffId)
          .orderBy('startDate', descending: false)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs.map((doc) {
          return HolidayRequestModel.fromJson({
            'id': doc.id,
            ...doc.data(),
          });
        }).toList();
      });
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }
}
