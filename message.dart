import 'source.dart';
import 'attachment.dart';
import 'focus_mode.dart';

/// Player color for chess.
enum PlayerColor { white, black }

/// Agent step status.
enum StepStatus { active, done, skipped, error }

/// Swarm agent role.
enum SwarmAgentRole { researcher, analyst, critic, synthesizer }

/// Swarm agent status.
enum SwarmAgentStatus { pending, thinking, done, error }

/// An agentic step shown in the live trace.
class AgentStep {
  final String id;
  final String label;
  final StepStatus status;
  final String? detail;

  const AgentStep({
    required this.id,
    required this.label,
    required this.status,
    this.detail,
  });

  factory AgentStep.fromJson(Map<String, dynamic> json) => AgentStep(
        id: json['id'] as String? ?? '',
        label: json['label'] as String? ?? '',
        status: StepStatus.values.firstWhere(
          (s) => s.name == json['status'],
          orElse: () => StepStatus.active,
        ),
        detail: json['detail'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'status': status.name,
        if (detail != null) 'detail': detail,
      };
}

/// A swarm agent run.
class SwarmAgentRun {
  final String id;
  final SwarmAgentRole role;
  final String label;
  final SwarmAgentStatus status;
  final String? output;
  final int? sourceCount;
  final String? model;

  const SwarmAgentRun({
    required this.id,
    required this.role,
    required this.label,
    required this.status,
    this.output,
    this.sourceCount,
    this.model,
  });

  factory SwarmAgentRun.fromJson(Map<String, dynamic> json) => SwarmAgentRun(
        id: json['id'] as String? ?? '',
        role: SwarmAgentRole.values.firstWhere(
          (r) => r.name == json['role'],
          orElse: () => SwarmAgentRole.researcher,
        ),
        label: json['label'] as String? ?? '',
        status: SwarmAgentStatus.values.firstWhere(
          (s) => s.name == json['status'],
          orElse: () => SwarmAgentStatus.pending,
        ),
        output: json['output'] as String?,
        sourceCount: json['sourceCount'] as int?,
        model: json['model'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'role': role.name,
        'label': label,
        'status': status.name,
        if (output != null) 'output': output,
        if (sourceCount != null) 'sourceCount': sourceCount,
        if (model != null) 'model': model,
      };
}

/// An image result from search.
class ImageResult {
  final String title;
  final String url;
  final String imgSrc;
  final String thumbnailSrc;
  final String description;

  const ImageResult({
    required this.title,
    required this.url,
    required this.imgSrc,
    required this.thumbnailSrc,
    this.description = '',
  });

  factory ImageResult.fromJson(Map<String, dynamic> json) => ImageResult(
        title: json['title'] as String? ?? '',
        url: json['url'] as String? ?? '',
        imgSrc: json['imgSrc'] as String? ?? '',
        thumbnailSrc: json['thumbnailSrc'] as String? ?? '',
        description: json['description'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'url': url,
        'imgSrc': imgSrc,
        'thumbnailSrc': thumbnailSrc,
        'description': description,
      };
}

/// A map place result.
class MapPlace {
  final String title;
  final double latitude;
  final double longitude;
  final String? address;
  final String? category;
  final String? description;
  final String? rating;
  final String? imgSrc;

  const MapPlace({
    required this.title,
    required this.latitude,
    required this.longitude,
    this.address,
    this.category,
    this.description,
    this.rating,
    this.imgSrc,
  });

  factory MapPlace.fromJson(Map<String, dynamic> json) => MapPlace(
        title: json['title'] as String? ?? '',
        latitude: (json['latitude'] as num?)?.toDouble() ?? 0,
        longitude: (json['longitude'] as num?)?.toDouble() ?? 0,
        address: json['address'] as String?,
        category: json['category'] as String?,
        description: json['description'] as String?,
        rating: json['rating'] as String?,
        imgSrc: json['imgSrc'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'latitude': latitude,
        'longitude': longitude,
        if (address != null) 'address': address,
        if (category != null) 'category': category,
        if (description != null) 'description': description,
        if (rating != null) 'rating': rating,
        if (imgSrc != null) 'imgSrc': imgSrc,
      };
}

/// A generated image.
class GeneratedImage {
  final String id;
  final String prompt;
  final String? url;
  final String status; // loading, done, error
  final String? error;

  const GeneratedImage({
    required this.id,
    required this.prompt,
    this.url,
    this.status = 'loading',
    this.error,
  });

  factory GeneratedImage.fromJson(Map<String, dynamic> json) => GeneratedImage(
        id: json['id'] as String? ?? '',
        prompt: json['prompt'] as String? ?? '',
        url: json['url'] as String?,
        status: json['status'] as String? ?? 'loading',
        error: json['error'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'prompt': prompt,
        if (url != null) 'url': url,
        'status': status,
        if (error != null) 'error': error,
      };
}

/// A slide in a presentation.
class Slide {
  final String title;
  final List<String> bullets;
  final String? notes;

  const Slide({required this.title, required this.bullets, this.notes});

  factory Slide.fromJson(Map<String, dynamic> json) => Slide(
        title: json['title'] as String? ?? '',
        bullets: (json['bullets'] as List?)?.cast<String>() ?? [],
        notes: json['notes'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'bullets': bullets,
        if (notes != null) 'notes': notes,
      };
}

/// A spreadsheet table.
class SheetTable {
  final String name;
  final List<List<String>> rows;

  const SheetTable({required this.name, required this.rows});

  factory SheetTable.fromJson(Map<String, dynamic> json) => SheetTable(
        name: json['name'] as String? ?? '',
        rows: (json['rows'] as List?)
                ?.map((r) => (r as List).cast<String>())
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {'name': name, 'rows': rows};
}

/// A project file (for website/doc artifacts).
class ProjectFile {
  final String path;
  final String content;

  const ProjectFile({required this.path, required this.content});

  factory ProjectFile.fromJson(Map<String, dynamic> json) => ProjectFile(
        path: json['path'] as String? ?? '',
        content: json['content'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {'path': path, 'content': content};
}

/// A chat message with all IncogniAI features.
class Message {
  final String id;
  final String role; // 'user', 'assistant', 'system'
  String content;
  final List<Source>? sources;
  final List<String>? followups;
  final List<Attachment>? attachments;
  final List<AgentStep>? steps;
  final List<SwarmAgentRun>? swarmAgents;
  final List<ImageResult>? searchImages;
  final List<MapPlace>? mapPlaces;
  final List<GeneratedImage>? generatedImages;
  final String? thinking;
  final int? thinkingMs;
  final FocusMode? focusMode;
  String? feedback; // 'up', 'down'
  final String? voiceUrl;
  final double? voiceDuration;
  bool streaming;
  final String? error;
  final int createdAt;

  // ─── Artifact snapshots (persisted per-chat) ─────────────
  final Map<String, dynamic>? chess;
  final Map<String, dynamic>? slides;
  final Map<String, dynamic>? sheet;
  final Map<String, dynamic>? website;
  final Map<String, dynamic>? doc;
  final bool? memorySaved;

  Message({
    required this.id,
    required this.role,
    required this.content,
    this.sources,
    this.followups,
    this.attachments,
    this.steps,
    this.swarmAgents,
    this.searchImages,
    this.mapPlaces,
    this.generatedImages,
    this.thinking,
    this.thinkingMs,
    this.focusMode,
    this.feedback,
    this.voiceUrl,
    this.voiceDuration,
    this.streaming = false,
    this.error,
    int? createdAt,
    this.chess,
    this.slides,
    this.sheet,
    this.website,
    this.doc,
    this.memorySaved,
  }) : createdAt = createdAt ?? DateTime.now().millisecondsSinceEpoch;

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        id: json['id'] as String? ?? '',
        role: json['role'] as String? ?? 'assistant',
        content: json['content'] as String? ?? '',
        sources: (json['sources'] as List?)
            ?.map((s) => Source.fromJson(s as Map<String, dynamic>))
            .toList(),
        followups: (json['followups'] as List?)?.cast<String>(),
        attachments: (json['attachments'] as List?)
            ?.map((a) => Attachment.fromJson(a as Map<String, dynamic>))
            .toList(),
        steps: (json['steps'] as List?)
            ?.map((s) => AgentStep.fromJson(s as Map<String, dynamic>))
            .toList(),
        swarmAgents: (json['swarmAgents'] as List?)
            ?.map((s) => SwarmAgentRun.fromJson(s as Map<String, dynamic>))
            .toList(),
        searchImages: (json['searchImages'] as List?)
            ?.map((i) => ImageResult.fromJson(i as Map<String, dynamic>))
            .toList(),
        mapPlaces: (json['mapPlaces'] as List?)
            ?.map((p) => MapPlace.fromJson(p as Map<String, dynamic>))
            .toList(),
        generatedImages: (json['generatedImages'] as List?)
            ?.map((g) => GeneratedImage.fromJson(g as Map<String, dynamic>))
            .toList(),
        thinking: json['thinking'] as String?,
        thinkingMs: json['thinkingMs'] as int?,
        focusMode: json['focusMode'] != null
            ? FocusMode.fromString(json['focusMode'] as String)
            : null,
        feedback: json['feedback'] as String?,
        voiceUrl: json['voiceUrl'] as String?,
        voiceDuration: (json['voiceDuration'] as num?)?.toDouble(),
        streaming: json['streaming'] as bool? ?? false,
        error: json['error'] as String?,
        createdAt: json['createdAt'] as int?,
        chess: json['chess'] as Map<String, dynamic>?,
        slides: json['slides'] as Map<String, dynamic>?,
        sheet: json['sheet'] as Map<String, dynamic>?,
        website: json['website'] as Map<String, dynamic>?,
        doc: json['doc'] as Map<String, dynamic>?,
        memorySaved: json['memorySaved'] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'role': role,
        'content': content,
        if (sources != null) 'sources': sources!.map((s) => s.toJson()).toList(),
        if (followups != null) 'followups': followups,
        if (attachments != null)
          'attachments': attachments!.map((a) => a.toJson()).toList(),
        if (steps != null) 'steps': steps!.map((s) => s.toJson()).toList(),
        if (swarmAgents != null)
          'swarmAgents': swarmAgents!.map((s) => s.toJson()).toList(),
        if (searchImages != null)
          'searchImages': searchImages!.map((i) => i.toJson()).toList(),
        if (mapPlaces != null)
          'mapPlaces': mapPlaces!.map((p) => p.toJson()).toList(),
        if (generatedImages != null)
          'generatedImages': generatedImages!.map((g) => g.toJson()).toList(),
        if (thinking != null) 'thinking': thinking,
        if (thinkingMs != null) 'thinkingMs': thinkingMs,
        if (focusMode != null) 'focusMode': focusMode!.name,
        if (feedback != null) 'feedback': feedback,
        if (voiceUrl != null) 'voiceUrl': voiceUrl,
        if (voiceDuration != null) 'voiceDuration': voiceDuration,
        'streaming': streaming,
        if (error != null) 'error': error,
        'createdAt': createdAt,
        if (chess != null) 'chess': chess,
        if (slides != null) 'slides': slides,
        if (sheet != null) 'sheet': sheet,
        if (website != null) 'website': website,
        if (doc != null) 'doc': doc,
        if (memorySaved != null) 'memorySaved': memorySaved,
      };

  bool get isUser => role == 'user';
  bool get isAssistant => role == 'assistant';
  bool get hasThinking => thinking != null && thinking!.isNotEmpty;
  bool get hasSources => sources != null && sources!.isNotEmpty;
  bool get hasFollowups => followups != null && followups!.isNotEmpty;
  bool get hasAttachments => attachments != null && attachments!.isNotEmpty;
  bool get hasSteps => steps != null && steps!.isNotEmpty;
  bool get hasSwarm => swarmAgents != null && swarmAgents!.isNotEmpty;
  bool get hasSearchImages => searchImages != null && searchImages!.isNotEmpty;
  bool get hasMapPlaces => mapPlaces != null && mapPlaces!.isNotEmpty;
  bool get hasGeneratedImages =>
      generatedImages != null && generatedImages!.isNotEmpty;
  bool get hasChess => chess != null;
  bool get hasSlides => slides != null;
  bool get hasSheet => sheet != null;
  bool get hasWebsite => website != null;
  bool get hasDoc => doc != null;
}
