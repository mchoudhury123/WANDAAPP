import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../firestore_sources/timeclock_firestore_source.dart';
import '../firestore_sources/worksites_firestore_source.dart';
import '../firestore_sources/shifts_firestore_source.dart';
import '../models/timeclock_model.dart';
import '../models/worksite_model.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/location_utils.dart';
import '../../core/utils/error_utils.dart';

class TimeClockRepository {
  final TimeClockFirestoreSource _timeClockSource = TimeClockFirestoreSource();
  final WorksitesFirestoreSource _worksitesSource = WorksitesFirestoreSource();
  final ShiftsFirestoreSource _shiftsSource = ShiftsFirestoreSource();

  /// Clock in with geofencing validation
  Future<TimeClockModel> clockIn({
    required String staffId,
    String? shiftId,
    required String worksiteId,
    String? notes,
  }) async {
    try {
      // Get current position
      final position = await LocationUtils.getCurrentPosition();
      if (position == null) {
        throw const AppError(message: 'Unable to get current location');
      }

      // Get worksite details
      final worksite = await _worksitesSource.getWorksiteById(worksiteId);
      if (worksite == null) {
        throw const AppError(message: 'Worksite not found');
      }

      // Validate geofence
      if (!LocationUtils.isWithinGeofence(position, worksite)) {
        throw const AppError(
          message: 'You must be within the worksite area to clock in',
        );
      }

      // If shiftId provided, validate clock window
      if (shiftId != null) {
        final shift = await _shiftsSource.getShiftsByStaffId(staffId)
            .then((shifts) => shifts.firstWhere((s) => s.id == shiftId));
        
        if (!LocationUtils.isWithinClockWindow(shift.start, DateTime.now())) {
          throw const AppError(
            message: 'Clock in is only allowed within 2 hours of shift start',
          );
        }
      }

      // Check if already clocked in
      final isClockedIn = await _timeClockSource.isStaffClockedIn(staffId);
      if (isClockedIn) {
        throw const AppError(message: 'You are already clocked in');
      }

      // Create clock in record
      final timeClock = TimeClockModel(
        id: '', // Will be set by Firestore
        staffId: staffId,
        shiftId: shiftId,
        type: AppConstants.clockInType,
        timestamp: DateTime.now(),
        worksiteId: worksiteId,
        geo: GeoLocation(
          lat: position.latitude,
          lng: position.longitude,
          accuracy: position.accuracy,
        ),
        method: AppConstants.mobileMethod,
        notes: notes,
        createdAt: DateTime.now(),
      );

      await _timeClockSource.createTimeClockRecord(timeClock);
      return timeClock;
    } catch (e) {
      if (e is AppError) rethrow;
      throw ErrorUtils.handleGenericException(e);
    }
  }

  /// Clock out with geofencing validation
  Future<TimeClockModel> clockOut({
    required String staffId,
    String? notes,
  }) async {
    try {
      // Check if currently clocked in
      final isClockedIn = await _timeClockSource.isStaffClockedIn(staffId);
      if (!isClockedIn) {
        throw const AppError(message: 'You are not currently clocked in');
      }

      // Get last clock in record to get worksite
      final lastClockIn = await _timeClockSource.getLastClockInRecord(staffId);
      if (lastClockIn == null) {
        throw const AppError(message: 'No clock in record found');
      }

      // Get current position
      final position = await LocationUtils.getCurrentPosition();
      if (position == null) {
        throw const AppError(message: 'Unable to get current location');
      }

      // Get worksite details
      final worksite = await _worksitesSource.getWorksiteById(lastClockIn.worksiteId);
      if (worksite == null) {
        throw const AppError(message: 'Worksite not found');
      }

      // Validate geofence (optional for clock out, but recommended)
      if (!LocationUtils.isWithinGeofence(position, worksite)) {
        throw const AppError(
          message: 'You should be within the worksite area to clock out',
        );
      }

      // Create clock out record
      final timeClock = TimeClockModel(
        id: '', // Will be set by Firestore
        staffId: staffId,
        shiftId: lastClockIn.shiftId,
        type: AppConstants.clockOutType,
        timestamp: DateTime.now(),
        worksiteId: lastClockIn.worksiteId,
        geo: GeoLocation(
          lat: position.latitude,
          lng: position.longitude,
          accuracy: position.accuracy,
        ),
        method: AppConstants.mobileMethod,
        notes: notes,
        createdAt: DateTime.now(),
      );

      await _timeClockSource.createTimeClockRecord(timeClock);
      return timeClock;
    } catch (e) {
      if (e is AppError) rethrow;
      throw ErrorUtils.handleGenericException(e);
    }
  }

  /// Get current clock status
  Future<Map<String, dynamic>> getCurrentClockStatus(String staffId) async {
    try {
      return await _timeClockSource.getCurrentClockStatus(staffId);
    } catch (e) {
      return {
        'isClockedIn': false,
        'lastClockIn': null,
        'clockInTime': null,
      };
    }
  }

  /// Get time clock records for staff
  Future<List<TimeClockModel>> getTimeClockRecords(String staffId) async {
    try {
      return await _timeClockSource.getTimeClockRecordsByStaffId(staffId);
    } catch (e) {
      throw ErrorUtils.handleGenericException(e);
    }
  }

  /// Stream time clock records for staff
  Stream<List<TimeClockModel>> streamTimeClockRecords(String staffId) {
    return _timeClockSource.streamCurrentStaffTimeClockRecords();
  }
}

// Provider
final timeClockRepositoryProvider = Provider<TimeClockRepository>((ref) {
  return TimeClockRepository();
});

// Current clock status provider
final currentClockStatusProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, staffId) async {
  final repository = ref.watch(timeClockRepositoryProvider);
  return await repository.getCurrentClockStatus(staffId);
});

// Time clock records provider
final timeClockRecordsProvider = StreamProvider.family<List<TimeClockModel>, String>((ref, staffId) {
  final repository = ref.watch(timeClockRepositoryProvider);
  return repository.streamTimeClockRecords(staffId);
});
