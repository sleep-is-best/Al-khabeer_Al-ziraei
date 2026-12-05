import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/database_service.dart';

final homeStatsProvider = FutureProvider<Map<String, int>>((ref) async {
  final dbService = DatabaseService();
  return await dbService.getDatabaseStats();
});
