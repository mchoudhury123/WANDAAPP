import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../models/worksite_model.dart';
import '../../core/utils/error_utils.dart';

class WorksitesFirestoreSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get all active worksites
  Future<List<WorksiteModel>> getActiveWorksites() async {
    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.worksitesCollection)
          .where('active', isEqualTo: true)
          .get();

      return querySnapshot.docs.map((doc) {
        return WorksiteModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    } catch (e) {
      throw ErrorUtils.handleGenericException(e);
    }
  }

  /// Get worksite by ID
  Future<WorksiteModel?> getWorksiteById(String worksiteId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.worksitesCollection)
          .doc(worksiteId)
          .get();

      if (!doc.exists) {
        return null;
      }

      return WorksiteModel.fromJson({
        'id': doc.id,
        ...doc.data()!,
      });
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    } catch (e) {
      throw ErrorUtils.handleGenericException(e);
    }
  }

  /// Stream all active worksites
  Stream<List<WorksiteModel>> streamActiveWorksites() {
    return _firestore
        .collection(AppConstants.worksitesCollection)
        .where('active', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return WorksiteModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    });
  }

  /// Get worksites by IDs
  Future<List<WorksiteModel>> getWorksitesByIds(List<String> worksiteIds) async {
    if (worksiteIds.isEmpty) {
      return [];
    }

    try {
      final querySnapshot = await _firestore
          .collection(AppConstants.worksitesCollection)
          .where(FieldPath.documentId, whereIn: worksiteIds)
          .get();

      return querySnapshot.docs.map((doc) {
        return WorksiteModel.fromJson({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    } catch (e) {
      throw ErrorUtils.handleFirestoreException(e);
    } catch (e) {
      throw ErrorUtils.handleGenericException(e);
    }
  }
}
