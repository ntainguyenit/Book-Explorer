import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/book_model.dart';

class AppProvider with ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  List<Book> _books = [];
  bool _isLoading = false;

  List<Book> get books => _books;
  bool get isLoading => _isLoading;

  Future<void> searchBooks(String query) async {
    if (query.isEmpty) return;

    _isLoading = true;
    notifyListeners();

    final url = Uri.parse(
        'https://www.googleapis.com/books/v1/volumes?q=$query&maxResults=10');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['items'] != null) {
          _books = (data['items'] as List)
              .map((item) => Book.fromJson(item))
              .toList();
        } else {
          _books = [];
        }
      }
    } catch (e) {
      print("Lỗi API: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  final List<Book> _favoriteBooks = [];
  List<Book> get favoriteBooks => _favoriteBooks;

  bool isFavorite(String id) => _favoriteBooks.any((book) => book.id == id);

  void toggleFavorite(Book book) {
    if (isFavorite(book.id)) {
      _favoriteBooks.removeWhere((item) => item.id == book.id);
    } else {
      _favoriteBooks.add(book);
    }
    notifyListeners();
  }

  bool _isLoggedIn = false;
  String _username = "";
  bool get isLoggedIn => _isLoggedIn;
  String get username => _username;

  bool login(String user, String pass) {
    if (user == "Test" && pass == "123456") {
      _isLoggedIn = true;
      _username = user;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _username = "";
    notifyListeners();
  }
}
