import '../database_service.dart';

class ChatConversation {
  final String id;
  final String? userId;
  final String? title;
  final DateTime createdAt;

  const ChatConversation({
    required this.id,
    this.userId,
    this.title,
    required this.createdAt,
  });

  factory ChatConversation.fromMap(Map<String, dynamic> map) {
    return ChatConversation(
      id: map['id'] as String,
      userId: map['user_id'] as String?,
      title: map['title'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'title': title,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

class ChatMessage {
  final String id;
  final String conversationId;
  final String role;
  final String content;
  final DateTime timestamp;

  const ChatMessage({
    required this.id,
    required this.conversationId,
    required this.role,
    required this.content,
    required this.timestamp,
  });

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      id: map['id'] as String,
      conversationId: map['conversation_id'] as String,
      role: map['role'] as String,
      content: map['content'] as String,
      timestamp: DateTime.parse(map['timestamp'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'conversation_id': conversationId,
      'role': role,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}

class ChatRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<String> createConversation(String? userId, String? title) async {
    final db = await _dbService.database;
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    await db.insert('chat_conversations', {
      'id': id,
      'user_id': userId,
      'title': title,
      'created_at': DateTime.now().toIso8601String(),
    });
    return id;
  }

  Future<void> addMessage(ChatMessage message) async {
    final db = await _dbService.database;
    await db.insert('chat_messages', message.toMap());
  }

  Future<List<ChatConversation>> getConversations(String? userId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'chat_conversations',
      where: 'user_id = ? OR (user_id IS NULL AND ? IS NULL)',
      whereArgs: [userId, userId],
      orderBy: 'created_at DESC',
    );
    return maps.map((m) => ChatConversation.fromMap(m)).toList();
  }

  Future<List<ChatMessage>> getMessages(String conversationId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'chat_messages',
      where: 'conversation_id = ?',
      whereArgs: [conversationId],
      orderBy: 'timestamp ASC',
    );
    return maps.map((m) => ChatMessage.fromMap(m)).toList();
  }
}
