import '../../../core/models/disease_components.dart';

class TreatmentRepository {
  // The 'treatments' table was removed in V4.
  // This repository is maintained with empty methods for backward compatibility 
  // during the migration phase but will return no data.

  Future<List<Treatment>> getAllTreatments() async {
    return [];
  }

  Future<Treatment?> getTreatmentById(String id) async {
    return null;
  }

  Future<void> updateTreatment(Treatment treatment) async {}

  Future<void> deleteTreatment(String id) async {}

  Future<void> insertTreatment(Treatment treatment) async {}

  Future<void> linkTreatmentToDisease(String diseaseId, String treatmentId, {int priority = 0, String? notes}) async {}
}
