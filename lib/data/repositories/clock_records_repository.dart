import '../firestore_sources/clock_records_firestore_source.dart';
import '../models/clock_record_model.dart';

class ClockRecordsRepository {
  final ClockRecordsFirestoreSource _firestoreSource;

  ClockRecordsRepository({
    ClockRecordsFirestoreSource? firestoreSource,
  }) : _firestoreSource = firestoreSource ?? ClockRecordsFirestoreSource();

  /// Get today's clock record for a staff member
  Future<ClockRecordModel?> getTodaysClockRecord(String staffId) {
    return _firestoreSource.getTodaysClockRecord(staffId);
  }

  /// Create a new clock action
  Future<ClockRecordModel> createClockAction({
    required String staffId,
    required String businessId,
    required ClockActionType action,
    String? notes,
  }) {
    return _firestoreSource.createClockAction(
      staffId: staffId,
      businessId: businessId,
      action: action,
      notes: notes,
    );
  }

  /// Get clock records for a date range
  Future<List<ClockRecordModel>> getClockRecords({
    required String staffId,
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _firestoreSource.getClockRecords(
      staffId: staffId,
      startDate: startDate,
      endDate: endDate,
    );
  }

  /// Get all staff currently clocked in
  Future<List<Map<String, dynamic>>> getCurrentlyClockedInStaff(String businessId) {
    return _firestoreSource.getCurrentlyClockedInStaff(businessId);
  }
}
