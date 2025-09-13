import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../models/payroll_model.dart';
import '../../core/utils/error_utils.dart';

class PayrollFirestoreSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get payroll records for a specific staff member
  Future<List<PayrollModel>> getPayrollRecordsByStaffId(String staffId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.payrollCollection)
          .where('staffId', isEqualTo: staffId)
          .orderBy('periodEnd', descending: true)
          .get();

      return querySnapshot.docs.map((doc) {
        return PayrollModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get payroll records for a specific period
  Future<List<PayrollModel>> getPayrollRecordsByPeriod(
    String staffId,
    DateTime periodStart,
    DateTime periodEnd,
  ) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.payrollCollection)
          .where('staffId', isEqualTo: staffId)
          .where('periodStart', isGreaterThanOrEqualTo: periodStart)
          .where('periodEnd', isLessThanOrEqualTo: periodEnd)
          .orderBy('periodEnd', descending: true)
          .get();

      return querySnapshot.docs.map((doc) {
        return PayrollModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get latest payroll record for a staff member
  Future<PayrollModel?> getLatestPayrollRecord(String staffId) async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.payrollCollection)
          .where('staffId', isEqualTo: staffId)
          .orderBy('periodEnd', descending: true)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return null;
      }

      final doc = querySnapshot.docs.first;
      return PayrollModel.fromJson({
        'id': doc.id,
        ...doc.data(),
      });
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get payroll record by ID
  Future<PayrollModel?> getPayrollRecordById(String payrollId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.payrollCollection)
          .doc(payrollId)
          .get();

      if (!doc.exists) {
        return null;
      }

      return PayrollModel.fromJson({
        'id': doc.id,
        ...doc.data()!,
      });
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Stream payroll records for current authenticated staff (mock implementation)
  Stream<List<PayrollModel>> streamCurrentStaffPayrollRecords() {
    // For now, return empty stream
    // In production, this would stream payroll records for the authenticated user
    return Stream.value([]);
  }

  /// Get payroll summary for current staff
  Future<Map<String, dynamic>> getPayrollSummary(String staffId) async {
    try {
      final records = await getPayrollRecordsByStaffId(staffId);
      
      if (records.isEmpty) {
        return {
          'totalRecords': 0,
          'totalGross': 0.0,
          'totalNet': 0.0,
          'totalCommission': 0.0,
          'totalTips': 0.0,
          'totalDeductions': 0.0,
          'latestRecord': null,
        };
      }

      final totalGross = records.fold<double>(0, (sum, record) => sum + record.gross);
      final totalNet = records.fold<double>(0, (sum, record) => sum + record.net);
      final totalCommission = records.fold<double>(0, (sum, record) => sum + record.commission);
      final totalTips = records.fold<double>(0, (sum, record) => sum + record.tips);
      final totalDeductions = records.fold<double>(0, (sum, record) => sum + record.deductions);

      return {
        'totalRecords': records.length,
        'totalGross': totalGross,
        'totalNet': totalNet,
        'totalCommission': totalCommission,
        'totalTips': totalTips,
        'totalDeductions': totalDeductions,
        'latestRecord': records.first,
      };
    } catch (e) {
      return {
        'totalRecords': 0,
        'totalGross': 0.0,
        'totalNet': 0.0,
        'totalCommission': 0.0,
        'totalTips': 0.0,
        'totalDeductions': 0.0,
        'latestRecord': null,
      };
    }
  }
}