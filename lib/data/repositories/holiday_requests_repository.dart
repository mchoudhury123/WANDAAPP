import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../firestore_sources/holiday_requests_firestore_source.dart';
import '../models/holiday_request_model.dart';
import '../../core/utils/error_utils.dart';

final holidayRequestsRepositoryProvider = Provider<HolidayRequestsRepository>((ref) {
  return HolidayRequestsRepository();
});

class HolidayRequestsRepository {
  final HolidayRequestsFirestoreSource _holidayRequestsSource = HolidayRequestsFirestoreSource();

  /// Create a new holiday request
  Future<String> createHolidayRequest(HolidayRequestModel request) async {
    try {
      return await _holidayRequestsSource.createHolidayRequest(request);
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get holiday requests for a specific staff member
  Future<List<HolidayRequestModel>> getHolidayRequestsByStaffId(String staffId) async {
    try {
      return await _holidayRequestsSource.getHolidayRequestsByStaffId(staffId);
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get pending holiday requests for a specific staff member
  Future<List<HolidayRequestModel>> getPendingHolidayRequestsByStaffId(String staffId) async {
    try {
      return await _holidayRequestsSource.getPendingHolidayRequestsByStaffId(staffId);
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
      await _holidayRequestsSource.updateHolidayRequestStatus(requestId, status, managerNotes);
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Stream holiday requests for a specific staff member
  Stream<List<HolidayRequestModel>> streamHolidayRequests(String staffId) {
    try {
      return _holidayRequestsSource.streamHolidayRequests(staffId);
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }
}
