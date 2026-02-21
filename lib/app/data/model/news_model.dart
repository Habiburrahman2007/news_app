class NewsResponse {
  final String status;
  final int totalResults;
  final List<Article> articles;

  NewsResponse({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    return NewsResponse(
      status: json["status"]?.toString() ?? "",
      totalResults: json["totalResults"] is int
          ? json["totalResults"]
          : int.tryParse(json["totalResults"].toString()) ?? 0,
      articles: (json["articles"] as List? ?? [])
          .map((e) => Article.fromJson(e))
          .toList(),
    );
  }
}

class Article {
  final String title;
  final String author;
  final String description;
  final String urlToImage;
  final String url;
  final String publishedAt;
  final String content;

  Article({
    required this.title,
    required this.author,
    required this.description,
    required this.urlToImage,
    required this.url,
    required this.publishedAt,
    required this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json["title"]?.toString() ?? "No Title",
      author: json["author"]?.toString() ?? "-",
      description: json["description"]?.toString() ?? "No Description",
      urlToImage: json["urlToImage"]?.toString() ?? "",
      url: json["url"]?.toString() ?? "",
      publishedAt: json["publishedAt"]?.toString() ?? "-",
      content: json["content"]?.toString() ?? "",
    );
  }
}
