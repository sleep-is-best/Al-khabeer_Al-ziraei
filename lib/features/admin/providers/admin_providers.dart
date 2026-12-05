import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';
import '../../../core/database/database_service.dart';
import '../models/audit_log.dart';

final auditLogsProvider = FutureProvider<List<AuditLog>>((ref) async {
  final db = await DatabaseService().database;
  final List<Map<String, dynamic>> maps = await db.query(
    'content_audit_logs',
    orderBy: 'timestamp DESC',
  );
  return List.generate(maps.length, (i) => AuditLog.fromMap(maps[i]));
});

final statsProvider = FutureProvider<Map<String, int>>((ref) async {
  return await DatabaseService().getDatabaseStats();
});
