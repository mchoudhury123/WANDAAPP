import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../firestore_sources/published_rotas_firestore_source.dart';
import '../models/published_rota_model.dart';

final publishedRotasFirestoreSourceProvider = Provider<PublishedRotasFirestoreSource>((ref) {
  return PublishedRotasFirestoreSource();
});

class PublishedRotasRepository {
  final PublishedRotasFirestoreSource _firestoreSource;

  PublishedRotasRepository(this._firestoreSource);

  /// Get upcoming published rotas for a staff member
  Future<List<PublishedRotaModel>> getUpcomingRotas(String staffId, {int days = 7}) async {
    return await _firestoreSource.getUpcomingRotas(staffId, days: days);
  }

  /// Get next published rota for a staff member
  Future<PublishedRotaModel?> getNextRota(String staffId) async {
    return await _firestoreSource.getNextRota(staffId);
  }

  /// Get published rotas for a specific month
  Future<List<PublishedRotaModel>> getRotasForMonth(String staffId, DateTime month) async {
    return await _firestoreSource.getRotasForMonth(staffId, month);
  }

  /// Stream upcoming published rotas for a staff member
  Stream<List<PublishedRotaModel>> streamUpcomingRotas(String staffId, {int days = 7}) {
    return _firestoreSource.streamUpcomingRotas(staffId, days: days);
  }

  /// Get published rota by ID
  Future<PublishedRotaModel?> getRotaById(String rotaId) async {
    return await _firestoreSource.getRotaById(rotaId);
  }
}

final publishedRotasRepositoryProvider = Provider<PublishedRotasRepository>((ref) {
  final firestoreSource = ref.watch(publishedRotasFirestoreSourceProvider);
  return PublishedRotasRepository(firestoreSource);
});
