class ArticleModel {
  final int id;
  final String title;
  final String? description;
  final String? thumb;
  final String? author;
  final String? publishDate;
  final int categoryId;

  const ArticleModel({
    required this.id,
    required this.title,
    required this.description,
    required this.thumb,
    required this.author,
    required this.publishDate,
    required this.categoryId,
  });

  factory ArticleModel.fromMap(Map<String, dynamic> map) {
    return ArticleModel(
      id: map['id'] ?? 0,
      title: map['title'] ?? '',
      description: map['description'],
      thumb: map['thumb'],
      author: map['author'],
      publishDate: map['publish_date'],
      categoryId: map['category_id'] ?? 0,
    );
  }
}