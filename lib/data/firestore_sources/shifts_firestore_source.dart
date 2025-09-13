import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../models/shift_model.dart';
import '../../core/utils/error_utils.dart';

class ShiftsFirestoreSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get shifts for a specific staff member
  Future<List<ShiftModel>> getShiftsByStaffId(String staffId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.shiftsCollection)
          .where('staffId', isEqualTo: staffId)
          .orderBy('start', descending: false)
          .get();

      return querySnapshot.docs.map((doc) {
        return ShiftModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get upcoming shifts for a specific staff member
  Future<List<ShiftModel>> getUpcomingShiftsByStaffId(String staffId) async {
    try {
      final now = DateTime.now();
      final querySnapshot = await _firestore
          .collection(AppConstants.shiftsCollection)
          .where('staffId', isEqualTo: staffId)
          .where('start', isGreaterThanOrEqualTo: now)
          .orderBy('start', descending: false)
          .limit(AppConstants.upcomingShiftsDays)
          .get();

      return querySnapshot.docs.map((doc) {
        return ShiftModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get shifts for a specific date range
  Future<List<ShiftModel>> getShiftsByDateRange(
    String staffId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.shiftsCollection)
          .where('staffId', isEqualTo: staffId)
          .where('start', isGreaterThanOrEqualTo: startDate)
          .where('start', isLessThanOrEqualTo: endDate)
          .orderBy('start', descending: false)
          .get();

      return querySnapshot.docs.map((doc) {
        return ShiftModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Stream shifts for current authenticated staff (mock implementation)
  Stream<List<ShiftModel>> streamCurrentStaffShifts() {
    // For now, return empty stream
    // In production, this would stream shifts for the authenticated user
    return Stream.value([]);
  }

  /// Stream upcoming shifts for current authenticated staff (mock implementation)
  Stream<List<ShiftModel>> streamUpcomingShifts() {
    // For now, return empty stream
    // In production, this would stream upcoming shifts for the authenticated user
    return Stream.value([]);
  }

  /// Get next shift for current authenticated staff (mock implementation)
  Future<ShiftModel?> getNextShift() async {
    // For now, return null
    // In production, this would get the next shift for the authenticated user
    return null;
  }
}