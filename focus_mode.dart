import 'package:flutter/material.dart';

/// Focus modes for IncogniAI search.
enum FocusMode {
  all('All', Icons.language, 'Search the web and answer'),
  nosearch('No Search', Icons.visibility_off_outlined, 'Answer from knowledge only'),
  code('Code', Icons.code, 'Optimize for programming'),
  academic('Academic', Icons.school_outlined, 'Scholarly sources only');

  const FocusMode(this.label, this.icon, this.description);

  final String label;
  final IconData icon;
  final String description;

  /// Parse from string (used when deserializing from JSON / API).
  static FocusMode fromString(String value) {
    return FocusMode.values.firstWhere(
      (m) => m.name == value,
      orElse: () => FocusMode.all,
    );
  }
}
