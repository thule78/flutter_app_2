import 'package:flutter/foundation.dart';
import '../repos/category_repo.dart';
import '../models/category_model.dart';

class CategoryProvider extends ChangeNotifier {
  CategoryProvider({CategoryRepo? repo}) : _repo = repo ?? CategoryRepo();

  final CategoryRepo _repo;

  List<CategoryModel> _categories = [];
  bool _isLoading = false;
  String? _error;

  List<CategoryModel> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;

Future<void> loadCategories() async {
  _isLoading = true;
  _error = null;
  notifyListeners();

  try {
    _categories = await _repo.getCategories();
  } catch (e) {
    _error = e.toString();
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}
}