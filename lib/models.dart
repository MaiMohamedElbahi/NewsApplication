class RegistrationModel {
  final bool status;
  final String message;
  final String? data;

  new({required this.status, required this.message, required this.data});
  factory RegistrationModel.fromJson(Map<String, dynamic> json) {
    return RegistrationModel(
      status: json["status"],
      message: json["message"],
      data: json["data"] ?? null,
    );
  }
}

class Article {
  final String? author, description, urlToImage, content;
  final String title, publishedAt;

  new({
    required this.author,
    required this.title,
    required this.description,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });
}

class NewsModel {
  final List<Article> articles;
  final String status;

  new({required this.articles, required this.status});
  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      articles: (json["articles"] as List).map((article) {
        return Article(
          author: article["author"],
          title: article["title"],
          description: article["description"],
          urlToImage: article["urlToImage"],
          publishedAt: article["publishedAt"],
          content: article["content"],
        );
      }).toList(),
      status: json["status"],
    );
  }
}
