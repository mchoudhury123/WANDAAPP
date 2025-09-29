import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../models/published_rota_model.dart';
import '../../core/utils/error_utils.dart';

class PublishedRotasFirestoreSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get upcoming published rotas for a staff member
  Future<List<PublishedRotaModel>> getUpcomingRotas(String staffId, {int days = 7}) async {
    try {
      final now = DateTime.now();
      final endDate = now.add(Duration(days: days));
      
      final querySnapshot = await _firestore
          .collection(AppConstants.publishedRotasCollection)
          .where('staffId', isEqualTo: staffId)
          .where('start', isGreaterThanOrEqualTo: now)
          .where('start', isLessThan: endDate)
          .orderBy('start')
          .get();

      return querySnapshot.docs.map((doc) {
        return PublishedRotaModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get next published rota for a staff member
  Future<PublishedRotaModel?> getNextRota(String staffId) async {
    try {
      final now = DateTime.now();
      
      final querySnapshot = await _firestore
          .collection(AppConstants.publishedRotasCollection)
          .where('staffId', isEqualTo: staffId)
          .where('start', isGreaterThan: now)
          .orderBy('start')
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return null;
      }

      final doc = querySnapshot.docs.first;
      return PublishedRotaModel.fromJson({
        'id': doc.id,
        ...doc.data(),
      });
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Get published rotas for a specific month
  Future<List<PublishedRotaModel>> getRotasForMonth(String staffId, DateTime month) async {
    try {
      final startOfMonth = DateTime(month.year, month.month, 1);
      final endOfMonth = DateTime(month.year, month.month + 1, 1);
      
      final querySnapshot = await _firestore
          .collection(AppConstants.publishedRotasCollection)
          .where('staffId', isEqualTo: staffId)
          .where('start', isGreaterThanOrEqualTo: startOfMonth)
          .where('start', isLessThan: endOfMonth)
          .orderBy('start')
          .get();

      return querySnapshot.docs.map((doc) {
        return PublishedRotaModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }

  /// Stream upcoming published rotas for a staff member
  Stream<List<PublishedRotaModel>> streamUpcomingRotas(String staffId, {int days = 7}) {
    final now = DateTime.now();
    final endDate = now.add(Duration(days: days));
    
    return _firestore
        .collection(AppConstants.publishedRotasCollection)
        .where('staffId', isEqualTo: staffId)
        .where('start', isGreaterThanOrEqualTo: now)
        .where('start', isLessThan: endDate)
        .orderBy('start')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return PublishedRotaModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    });
  }

  /// Get published rota by ID
  Future<PublishedRotaModel?> getRotaById(String rotaId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.publishedRotasCollection)
          .doc(rotaId)
          .get();

      if (!doc.exists) {
        return null;
      }

      return PublishedRotaModel.fromJson({
        'id': doc.id,
        ...doc.data()!,
      });
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    }
  }
}
