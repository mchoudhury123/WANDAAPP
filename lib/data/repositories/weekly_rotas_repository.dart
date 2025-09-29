import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../firestore_sources/weekly_rotas_firestore_source.dart';
import '../models/weekly_rota_model.dart';

final weeklyRotasRepositoryProvider = Provider<WeeklyRotasRepository>((ref) {
  return WeeklyRotasRepository(
    weeklyRotasFirestoreSource: WeeklyRotasFirestoreSource(),
  );
});

class WeeklyRotasRepository {
  final WeeklyRotasFirestoreSource _weeklyRotasFirestoreSource;

  WeeklyRotasRepository({
    required WeeklyRotasFirestoreSource weeklyRotasFirestoreSource,
  }) : _weeklyRotasFirestoreSource = weeklyRotasFirestoreSource;

  Future<List<IndividualShiftModel>> getUpcomingShifts(String staffId, {int limit = 3}) {
    return _weeklyRotasFirestoreSource.getUpcomingShifts(staffId, limit: limit);
  }

  Future<IndividualShiftModel?> getNextShift(String staffId) {
    return _weeklyRotasFirestoreSource.getNextShift(staffId);
  }

  Future<List<IndividualShiftModel>> getShiftsForMonth(String staffId, DateTime month) {
    return _weeklyRotasFirestoreSource.getShiftsForMonth(staffId, month);
  }
}
