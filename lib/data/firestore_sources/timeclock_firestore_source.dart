import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../models/timeclock_model.dart';
import '../../core/utils/error_utils.dart';

class TimeClockFirestoreSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Create a new time clock record
  Future<void> createTimeClockRecord(TimeClockModel timeClock) async {
    try {
      await _firestore
          .collection(AppConstants.timeClockCollection)
          .add(timeClock.toJson());
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get time clock records for a specific staff member
  Future<List<TimeClockModel>> getTimeClockRecordsByStaffId(String staffId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.timeClockCollection)
          .where('staffId', isEqualTo: staffId)
          .orderBy('timestamp', descending: true)
          .get();

      return querySnapshot.docs.map((doc) {
        return TimeClockModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get time clock records for a specific date range
  Future<List<TimeClockModel>> getTimeClockRecordsByDateRange(
    String staffId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.timeClockCollection)
          .where('staffId', isEqualTo: staffId)
          .where('timestamp', isGreaterThanOrEqualTo: startDate)
          .where('timestamp', isLessThanOrEqualTo: endDate)
          .orderBy('timestamp', descending: true)
          .get();

      return querySnapshot.docs.map((doc) {
        return TimeClockModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get the last clock in record for a staff member
  Future<TimeClockModel?> getLastClockInRecord(String staffId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.timeClockCollection)
          .where('staffId', isEqualTo: staffId)
          .where('type', isEqualTo: AppConstants.clockInType)
          .orderBy('timestamp', descending: true)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return null;
      }

      final doc = querySnapshot.docs.first;
      return TimeClockModel.fromJson({
        'id': doc.id,
        ...doc.data(),
      });
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get the last clock out record for a staff member
  Future<TimeClockModel?> getLastClockOutRecord(String staffId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.timeClockCollection)
          .where('staffId', isEqualTo: staffId)
          .where('type', isEqualTo: AppConstants.clockOutType)
          .orderBy('timestamp', descending: true)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return null;
      }

      final doc = querySnapshot.docs.first;
      return TimeClockModel.fromJson({
        'id': doc.id,
        ...doc.data(),
      });
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Check if staff is currently clocked in
  Future<bool> isStaffClockedIn(String staffId) async {
    try {
      final lastClockIn = await getLastClockInRecord(staffId);
      final lastClockOut = await getLastClockOutRecord(staffId);

      if (lastClockIn == null) {
        return false;
      }

      if (lastClockOut == null) {
        return true; // Clocked in but never clocked out
      }

      // Check if last clock in is after last clock out
      return lastClockIn.timestamp.isAfter(lastClockOut.timestamp);
    } catch (e) {
      return false;
    }
  }

  /// Stream time clock records for current authenticated staff (mock implementation)
  Stream<List<TimeClockModel>> streamCurrentStaffTimeClockRecords() {
    // For now, return empty stream
    // In production, this would stream time clock records for the authenticated user
    return Stream.value([]);
  }

  /// Get current clock status for staff
  Future<Map<String, dynamic>> getCurrentClockStatus(String staffId) async {
    try {
      final isClockedIn = await isStaffClockedIn(staffId);
      final lastClockIn = await getLastClockInRecord(staffId);

      return {
        'isClockedIn': isClockedIn,
        'lastClockIn': lastClockIn,
        'clockInTime': lastClockIn?.timestamp,
      };
    } catch (e) {
      return {
        'isClockedIn': false,
        'lastClockIn': null,
        'clockInTime': null,
      };
    }
  }
}