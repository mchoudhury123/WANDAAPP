import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../firestore_sources/shifts_firestore_source.dart';
import '../models/shift_model.dart';
import '../../core/utils/error_utils.dart';

final shiftsRepositoryProvider = Provider<ShiftsRepository>((ref) {
  return ShiftsRepository();
});

class ShiftsRepository {
  final ShiftsFirestoreSource _shiftsSource = ShiftsFirestoreSource();

  /// Get upcoming shifts for a specific staff member
  Future<List<ShiftModel>> getUpcomingShifts(String staffId) async {
    try {
      return await _shiftsSource.getUpcomingShiftsByStaffId(staffId);
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get shifts for a specific staff member
  Future<List<ShiftModel>> getShiftsByStaffId(String staffId) async {
    try {
      return await _shiftsSource.getShiftsByStaffId(staffId);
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
      return await _shiftsSource.getShiftsByDateRange(staffId, startDate, endDate);
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get next shift for a specific staff member
  Future<ShiftModel?> getNextShift(String staffId) async {
    try {
      final upcomingShifts = await _shiftsSource.getUpcomingShiftsByStaffId(staffId);
      if (upcomingShifts.isNotEmpty) {
        return upcomingShifts.first;
      }
      return null;
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Stream upcoming shifts for a specific staff member
  Stream<List<ShiftModel>> streamUpcomingShifts(String staffId) {
    try {
      return _shiftsSource.streamUpcomingShifts();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }
}
