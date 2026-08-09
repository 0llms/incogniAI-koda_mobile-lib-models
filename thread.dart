import 'message.dart';

/// A conversation thread.
class Thread {
  final String id;
  String title;
  final List<Message> messages;
  final int createdAt;
  int updatedAt;
  String? shareId;
  String? customAIId;

  Thread({
    required this.id,
    required this.title,
    List<Message>? messages,
    int? createdAt,
    int? updatedAt,
    this.shareId,
    this.customAIId,
  })  : messages = messages ?? [],
        createdAt = createdAt ?? DateTime.now().millisecondsSinceEpoch,
        updatedAt = updatedAt ?? DateTime.now().millisecondsSinceEpoch;

  factory Thread.fromJson(Map<String, dynamic> json) => Thread(
        id: json['id'] as String? ?? '',
        title: json['title'] as String? ?? 'New Chat',
        messages: (json['messages'] as List?)
                ?.map((m) => Message.fromJson(m as Map<String, dynamic>))
                .toList() ??
            [],
        createdAt: json['createdAt'] as int?,
        updatedAt: json['updatedAt'] as int?,
        shareId: json['shareId'] as String?,
        customAIId: json['customAIId'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'messages': messages.map((m) => m.toJson()).toList(),
        'createdAt': createdAt,
        'updatedAt': updatedAt,
        if (shareId != null) 'shareId': shareId,
        if (customAIId != null) 'customAIId': customAIId,
      };

  /// The last message in the thread.
  Message? get lastMessage => messages.isNotEmpty ? messages.last : null;

  /// Preview text for thread list.
  String get preview {
    if (messages.isEmpty) return '';
    final last = messages.last;
    if (last.content.length > 80) return '${last.content.substring(0, 80)}…';
    return last.content;
  }
}
