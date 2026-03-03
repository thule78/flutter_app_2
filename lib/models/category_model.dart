class CategoryModel {
  final int id;
  final String name;
  final String? link;
  final int articlesCount;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.link,
    required this.articlesCount,
  });

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] ?? 0,
      name: map['name'] ?? '',
      link: map['link'],
      // API key is snake_case: articles_count
      articlesCount: map['articles_count'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'link': link,
      'articles_count': articlesCount,
    };
  }
}