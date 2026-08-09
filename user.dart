/// User plan tiers.
enum Plan { free, go, pro, max, ultra }

/// A custom AI persona.
class CustomAI {
  final String id;
  final String name;
  final String description;
  final String instructions;
  final int createdAt;
  final List<String>? promptStarters;
  final String? avatarUrl;
  final String? authorId;
  final String? authorName;

  const CustomAI({
    required this.id,
    required this.name,
    required this.description,
    required this.instructions,
    required this.createdAt,
    this.promptStarters,
    this.avatarUrl,
    this.authorId,
    this.authorName,
  });

  factory CustomAI.fromJson(Map<String, dynamic> json) => CustomAI(
        id: json['id'] as String? ?? '',
        name: json['name'] as String? ?? '',
        description: json['description'] as String? ?? '',
        instructions: json['instructions'] as String? ?? '',
        createdAt: json['createdAt'] as int? ?? 0,
        promptStarters: (json['promptStarters'] as List?)?.cast<String>(),
        avatarUrl: json['avatarUrl'] as String?,
        authorId: json['authorId'] as String?,
        authorName: json['authorName'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'instructions': instructions,
        'createdAt': createdAt,
        if (promptStarters != null) 'promptStarters': promptStarters,
        if (avatarUrl != null) 'avatarUrl': avatarUrl,
        if (authorId != null) 'authorId': authorId,
        if (authorName != null) 'authorName': authorName,
      };
}

/// Public user shape.
class User {
  final String id;
  final String name;
  final String email;
  final Plan plan;
  final bool onboarded;
  final bool emailVerified;
  final int credits;
  final String? defaultAgent;
  final String? avatarColor;
  final int createdAt;
  final bool twoFactorEnabled;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.plan = Plan.free,
    this.onboarded = false,
    this.emailVerified = false,
    this.credits = 0,
    this.defaultAgent,
    this.avatarColor,
    this.createdAt = 0,
    this.twoFactorEnabled = false,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'] as String? ?? '',
        name: json['name'] as String? ?? '',
        email: json['email'] as String? ?? '',
        plan: Plan.values.firstWhere(
          (p) => p.name == json['plan'],
          orElse: () => Plan.free,
        ),
        onboarded: json['onboarded'] as bool? ?? false,
        emailVerified: json['emailVerified'] as bool? ?? false,
        credits: json['credits'] as int? ?? 0,
        defaultAgent: json['defaultAgent'] as String?,
        avatarColor: json['avatarColor'] as String?,
        createdAt: json['createdAt'] as int? ?? 0,
        twoFactorEnabled: json['twoFactorEnabled'] as bool? ?? false,
      );

  /// Whether this plan allows agent mode.
  bool get canAgent => plan == Plan.pro || plan == Plan.max || plan == Plan.ultra;

  /// Whether this plan allows swarm mode.
  bool get canSwarm => plan == Plan.pro || plan == Plan.max || plan == Plan.ultra;

  /// Whether this plan allows image generation.
  bool get canImageGen => plan == Plan.pro || plan == Plan.max || plan == Plan.ultra;

  /// User initials for avatar.
  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }
}
