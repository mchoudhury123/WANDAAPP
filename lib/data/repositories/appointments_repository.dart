import '../firestore_sources/appointments_firestore_source.dart';
import '../models/appointment_model.dart';

class AppointmentsRepository {
  final AppointmentsFirestoreSource _firestoreSource;

  AppointmentsRepository({
    AppointmentsFirestoreSource? firestoreSource,
  }) : _firestoreSource = firestoreSource ?? AppointmentsFirestoreSource();

  /// Get appointments for a specific staff member
  Future<List<AppointmentModel>> getAppointmentsForStaff(
    String staffId, {
    String? businessId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    return _firestoreSource.getAppointmentsForStaff(
      staffId,
      businessId: businessId,
      startDate: startDate,
      endDate: endDate,
    );
  }

  /// Get today's appointments for a staff member
  Future<List<AppointmentModel>> getTodaysAppointments(String staffId, {String? businessId}) async {
    return _firestoreSource.getTodaysAppointments(staffId, businessId: businessId);
  }

  /// Get this week's appointments for a staff member
  Future<List<AppointmentModel>> getThisWeekAppointments(String staffId, {String? businessId}) async {
    return _firestoreSource.getThisWeekAppointments(staffId, businessId: businessId);
  }

  /// Get all appointments for a staff member (with reasonable limit)
  Future<List<AppointmentModel>> getAllAppointments(String staffId, {String? businessId}) async {
    return _firestoreSource.getAllAppointments(staffId, businessId: businessId);
  }

  /// Get appointment statistics for a staff member
  Future<Map<String, int>> getAppointmentStats(String staffId, {String? businessId, DateTime? date}) async {
    return _firestoreSource.getAppointmentStats(staffId, businessId: businessId, date: date);
  }

  /// Calculate total revenue for appointments
  Future<double> calculateRevenue(String staffId, {String? businessId, DateTime? date}) async {
    return _firestoreSource.calculateRevenue(staffId, businessId: businessId, date: date);
  }

}
