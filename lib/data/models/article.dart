import 'dart:convert';

class Article {
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? urlToImage;
  final String? sourceName;
  final String? content;
  final String? publishedAt;

  Article({
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    this.sourceName,
    this.content,
    this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> j) {
    return Article(
      author: j['author'] as String?,
      title: (j['title'] ?? '') as String,
      description: j['description'] as String?,
      url: j['url'] as String? ?? '',
      urlToImage: j['urlToImage'] as String?,
      sourceName: (j['source']?['name']) as String?,
      content: j['content'] as String?,
      publishedAt: j['publishedAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'author': author,
    'title': title,
    'description': description,
    'url': url,
    'urlToImage': urlToImage,
    'source': {'name': sourceName},
    'content': content,
    'publishedAt': publishedAt,
  };

  // used for storing as JSON string in the cache
  String toRawJson() => jsonEncode(toJson());

  static Article fromRawJson(String raw) => Article.fromJson(jsonDecode(raw));
}
