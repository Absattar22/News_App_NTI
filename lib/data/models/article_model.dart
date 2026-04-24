class Model {
  final String status;
  final List<Article> articles;

  Model({required this.status, required this.articles});
  factory Model.fromJson(Map<String, dynamic> json) {
    return Model(
      status: json['status'] ?? '',
      articles: (json['articles'] as List<dynamic>)
          .map((article) => Article.fromJson(article))
          .toList(),
    );
  }
}

class Article {
  final String? author;
  final String title;
  final String description;
  final String url;
  final String imageUrl;
  final String publishedAt;
  final String content;
  final String sourceName;

  Article({
    this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.imageUrl,
    required this.publishedAt,
    required this.content,
    required this.sourceName,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      author: json['author'],
      title: json['title'] ?? 'No Title',
      description: json['description'] ?? '',
      url: json['url'] ?? '',
      imageUrl: json['urlToImage'] ?? '',
      publishedAt: json['publishedAt'] ?? '',
      content: json['content'] ?? '',
      sourceName: json['source']?['name'] ?? 'Unknown Source',
    );
  }
}
