import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/models/diagnosis_history.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/database/repositories/chat_repository.dart';

final historyListProvider = FutureProvider<List<DiagnosisSession>>((ref) async {
  final repo = ref.watch(historyRepositoryProvider);
  final lang = ref.watch(appPreferencesProvider).language.code;
  return repo.getAllHistory(lang);
});

final chatHistoryProvider = FutureProvider<List<ChatConversation>>((ref) async {
  final repo = ref.watch(chatRepositoryProvider);
  // In a real app, we would get the actual user ID from an auth provider.
  // For now, we fetch all (userId: null) or a specific one if implemented.
  return repo.getConversations(null);
});
