/// A web search result source / citation.
class Source {
  final String url;
  final String title;
  final String content;
  final String? snippet;

  const Source({
    required this.url,
    required this.title,
    this.content = '',
    this.snippet,
  });

  factory Source.fromJson(Map<String, dynamic> json) => Source(
        url: json['url'] as String? ?? '',
        title: json['title'] as String? ?? '',
        content: json['content'] as String? ?? '',
        snippet: json['snippet'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'url': url,
        'title': title,
        'content': content,
        if (snippet != null) 'snippet': snippet,
      };

  /// Extract domain from URL (e.g. "example.com").
  String get domain {
    try {
      return Uri.parse(url).host.replaceFirst('www.', '');
    } catch (_) {
      return url;
    }
  }

  /// Favicon URL using Google's service.
  String get faviconUrl =>
      'https://www.google.com/s2/favicons?domain=$domain&sz=32';
}
