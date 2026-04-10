class MessageModel {
  const MessageModel({
    required this.id,
    required this.sessionId,
    required this.content,
    this.imageUrl,
    required this.createdAt,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
    id: json['id'] as String,
    sessionId: json['session_id'] as String,
    content: json['content'] as String,
    imageUrl: json['image_url'] as String?,
    createdAt: DateTime.parse(json['created_at'] as String),
  );

  final String id;
  final String sessionId;
  final String content;
  final String? imageUrl;
  final DateTime createdAt;

  bool isMine(String currentSessionId) {
    return sessionId == currentSessionId;
  }

  bool get hasContent {
    return content.trim().isNotEmpty;
  }

  bool get hasImage {
    return imageUrl != null && imageUrl!.trim().isNotEmpty;
  }
}
