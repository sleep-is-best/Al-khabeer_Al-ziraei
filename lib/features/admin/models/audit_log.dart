class AuditLog {
  final String id;
  final String? userId;
  final String action;
  final String tableName;
  final String recordId;
  final DateTime timestamp;

  const AuditLog({
    required this.id,
    this.userId,
    required this.action,
    required this.tableName,
    required this.recordId,
    required this.timestamp,
  });

  factory AuditLog.fromMap(Map<String, dynamic> map) {
    return AuditLog(
      id: map['id'] as String,
      userId: map['user_id'] as String?,
      action: map['action'] as String,
      tableName: map['table_name'] as String,
      recordId: map['record_id'] as String,
      timestamp: DateTime.parse(map['timestamp'] as String),
    );
  }
}
