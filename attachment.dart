import 'dart:typed_data';

/// Attachment kind.
enum AttachmentKind { image, text, audio, other }

/// A file attachment on a message.
class Attachment {
  final String id;
  final String name;
  final AttachmentKind kind;
  final String mime;
  final int size;

  /// For images/audio: raw base64 (no data: prefix). For text: UTF-8 text.
  /// Stripped from persisted copy to keep threads small.
  final String? data;

  /// In-memory bytes for display before upload (transient).
  final Uint8List? bytes;

  /// Small data-URL thumbnail for image previews (persisted on the message).
  final String? thumbUrl;

  const Attachment({
    required this.id,
    required this.name,
    required this.kind,
    required this.mime,
    required this.size,
    this.data,
    this.bytes,
    this.thumbUrl,
  });

  factory Attachment.fromJson(Map<String, dynamic> json) => Attachment(
        id: json['id'] as String? ?? '',
        name: json['name'] as String? ?? '',
        kind: _kindFromString(json['kind'] as String? ?? 'other'),
        mime: json['mime'] as String? ?? '',
        size: json['size'] as int? ?? 0,
        thumbUrl: json['thumbUrl'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'kind': kind.name,
        'mime': mime,
        'size': size,
        if (thumbUrl != null) 'thumbUrl': thumbUrl,
      };

  static AttachmentKind _kindFromString(String s) {
    return AttachmentKind.values.firstWhere(
      (k) => k.name == s,
      orElse: () => AttachmentKind.other,
    );
  }

  /// Human-readable file size.
  String get sizeLabel {
    if (size < 1024) return '$size B';
    if (size < 1024 * 1024) return '${(size / 1024).toStringAsFixed(1)} KB';
    return '${(size / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
