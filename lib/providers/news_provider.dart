import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsProvider with ChangeNotifier {
  List<News> _items = [];
  String _searchQuery = "";
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Lấy danh sách hiển thị dựa trên tìm kiếm
  List<News> get items {
    if (_searchQuery.isEmpty) return _items;
    return _items.where((news) => news.title.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
  }

  // Danh sách yêu thích
  List<News> get favoriteItems => _items.where((item) => item.isFavorite).toList();

  Future<void> fetchNews() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        _items = data.map((item) => News.fromJson(item)).toList();
      } else {
        _errorMessage = "Lỗi server: ${response.statusCode}";
      }
    } catch (e) {
      _errorMessage = "Không có kết nối mạng.";
    }
    _isLoading = false;
    notifyListeners();
  }

  void searchNews(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleFavorite(int id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index].isFavorite = !_items[index].isFavorite;
      notifyListeners();
    }
  }
}