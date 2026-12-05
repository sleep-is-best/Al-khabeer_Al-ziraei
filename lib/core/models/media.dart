class MediaFile {
  final String id;
  final String filePath;
  final String? fileType;
  final String? mimeType;
  final int? fileSize;
  final int? width;
  final int? height;
  final DateTime createdAt;

  const MediaFile({
    required this.id,
    required this.filePath,
    this.fileType,
    this.mimeType,
    this.fileSize,
    this.width,
    this.height,
    required this.createdAt,
  });

  factory MediaFile.fromMap(Map<String, dynamic> map) {
    return MediaFile(
      id: map['id'] as String,
      filePath: map['file_path'] as String,
      fileType: map['file_type'] as String?,
      mimeType: map['mime_type'] as String?,
      fileSize: map['file_size'] as int?,
      width: map['width'] as int?,
      height: map['height'] as int?,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'file_path': filePath,
      'file_type': fileType,
      'mime_type': mimeType,
      'file_size': fileSize,
      'width': width,
      'height': height,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
