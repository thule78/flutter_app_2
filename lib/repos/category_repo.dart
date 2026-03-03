import '../models/category_model.dart';
import 'api_client.dart';

class CategoryRepo {
  CategoryRepo({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  Future<List<CategoryModel>> getCategories() async {
    final list = await _apiClient.getDataList('/categories_news');

    return list
        .whereType<Map<String, dynamic>>()
        .map(CategoryModel.fromMap)
        .toList();
  }
}