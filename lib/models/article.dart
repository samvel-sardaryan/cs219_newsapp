class Article {
  final String title;
  final String? description;
  final String? imageUrl;
  final String? content;

  Article({
    required this.title,
    this.description,
    this.imageUrl,
    this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? "No title",
      description: json['description'],
      imageUrl: json['urlToImage'],
      content: json['content'],
    );
  }
}
