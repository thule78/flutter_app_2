import '../models/article_model.dart';
import 'api_client.dart';

class ArticleRepo {
  ArticleRepo({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  Future<List<ArticleModel>> getArticlesByCategory({
    required int categoryId,
    int page = 1,
  }) async {
    final list = await _apiClient.getDataList(
      '/categories_news/$categoryId/articles?page=$page',
    );

    return list
        .whereType<Map<String, dynamic>>()
        .map(ArticleModel.fromMap)
        .toList();
  }
}