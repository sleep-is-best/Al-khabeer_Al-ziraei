import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:io';
import '../../../core/services/image_service.dart';
import '../../../core/services/ai_service.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/models/diagnosis_history.dart';
import '../../../core/database/repositories/history_repository.dart';
import '../../history/providers/history_providers.dart';
import 'package:uuid/uuid.dart';

final imageServiceProvider = Provider((ref) => ImageService());
final aiServiceProvider = Provider((ref) => AIService(ref.watch(aiModelRepositoryProvider)));

final diagnosisControllerProvider = StateNotifierProvider<DiagnosisController, AsyncValue<DiagnosisSession?>>((ref) {
  return DiagnosisController(
    ref.watch(aiServiceProvider),
    ref.watch(historyRepositoryProvider),
    ref,
  );
});

class DiagnosisController extends StateNotifier<AsyncValue<DiagnosisSession?>> {
  final AIService _aiService;
  final HistoryRepository _historyRepository;
  final Ref ref;

  DiagnosisController(this._aiService, this._historyRepository, this.ref) : super(const AsyncValue.data(null));

  Future<DiagnosisSession?> diagnose(File imageFile) async {
    state = const AsyncValue.loading();
    try {
      final imageService = ref.read(imageServiceProvider);
      final persistentPath = await imageService.saveImageToLocal(imageFile);
      final persistentFile = File(persistentPath);

      final predictions = await _aiService.runInference(persistentFile);
      
      final uuid = const Uuid();
      final sessionId = uuid.v4();
      final diagnosisPredictions = predictions.map((p) => DiagnosisPrediction(
        id: uuid.v4(),
        sessionId: sessionId,
        diseaseId: p.diseaseId,
        confidence: p.confidence,
        classIndex: p.classIndex,
        diseaseName: p.diseaseId != null ? null : p.labelAr, // diseaseName is only for local display if no diseaseId
      )).toList();

      final session = DiagnosisSession(
        id: sessionId,
        imagePath: persistentPath,
        createdAt: DateTime.now(),
        predictions: diagnosisPredictions,
      );

      await _historyRepository.saveSession(session);
      
      ref.invalidate(historyListProvider);
      
      state = AsyncValue.data(session);
      return session;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }
  
  void reset() {
    state = const AsyncValue.data(null);
  }
}
