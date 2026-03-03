import 'package:flutter/foundation.dart';
import '../models/article_model.dart';
import '../repos/article_repo.dart';

class ArticleProvider extends ChangeNotifier {
  ArticleProvider({ArticleRepo? repo}) : _repo = repo ?? ArticleRepo();

  final ArticleRepo _repo;

  // ✅ Avoid the “overwrite whole list” mistake:
  // Store articles per categoryId
  final Map<int, List<ArticleModel>> _articlesByCategory = {};

  // Loading & error per categoryId
  final Map<int, bool> _loadingByCategory = {};
  final Map<int, String?> _errorByCategory = {};

  List<ArticleModel> getArticles(int categoryId) =>
      _articlesByCategory[categoryId] ?? [];

  bool isLoading(int categoryId) => _loadingByCategory[categoryId] ?? false;

  String? error(int categoryId) => _errorByCategory[categoryId];

  Future<void> loadArticlesByCategory({
    required int categoryId,
    int page = 1,
  }) async {
    _loadingByCategory[categoryId] = true;
    _errorByCategory[categoryId] = null;
    notifyListeners();

    try {
      final articles = await _repo.getArticlesByCategory(
        categoryId: categoryId,
        page: page,
      );
      _articlesByCategory[categoryId] = articles;
    } catch (e) {
      _errorByCategory[categoryId] = e.toString();
    } finally {
      _loadingByCategory[categoryId] = false;
      notifyListeners();
    }
  }
}