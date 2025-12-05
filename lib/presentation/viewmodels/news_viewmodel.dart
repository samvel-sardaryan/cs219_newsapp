import 'package:flutter/material.dart';
import '../../data/models/article.dart';
import '../../data/sources/news_api_service.dart';
import '../../data/local/local_cache.dart';
import '../../domain/repository/news_repository.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class NewsViewModel extends ChangeNotifier {
  final NewsRepository repository;
  final Connectivity connectivity;

  List<Article> articles = [];
  bool isLoading = false;
  String? selectedCategory;
  String? lastQuery;
  String? errorMessage;
  bool isOffline = false;

  NewsViewModel({required NewsApiService api, required LocalCache cache, required this.connectivity})
      : repository = NewsRepository(api: api, cache: cache) {
    _init();
  }

  Future<void> _init() async {
    // initial load: try remote, else cached
    await load();
    // listen connectivity changes optionally
  }

  Future<void> load({String? category, String? q, bool forceRemote = false}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    selectedCategory = category ?? selectedCategory;
    lastQuery = q ?? lastQuery;
    final conn = await connectivity.checkConnectivity();
    isOffline = (conn == ConnectivityResult.none);

    try {
      if (!isOffline || forceRemote) {
        final remote = await repository.fetchRemote(category: selectedCategory, q: lastQuery);
        articles = remote;
      } else {
        // offline and no force: load cached
        final cached = await repository.fetchCached();
        if (lastQuery != null && lastQuery!.isNotEmpty) {
          articles = _filterByQuery(cached, lastQuery!);
        } else {
          articles = cached;
        }
      }
    } catch (e) {
      // fallback to cache on any error
      final cached = await repository.fetchCached();
      if (lastQuery != null && lastQuery!.isNotEmpty) {
        articles = _filterByQuery(cached, lastQuery!);
      } else {
        articles = cached;
      }
      errorMessage = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  List<Article> _filterByQuery(List<Article> list, String q) {
    final qq = q.toLowerCase();
    return list.where((a) {
      final t = (a.title ?? '').toLowerCase();
      final d = (a.description ?? '').toLowerCase();
      return t.contains(qq) || d.contains(qq);
    }).toList();
  }

  Future<void> refresh() async {
    await load(category: selectedCategory, q: lastQuery, forceRemote: true);
  }

  Future<void> applyCategory(String? category) async {
    selectedCategory = category;
    await load(category: selectedCategory, q: lastQuery);
  }

  Future<void> search(String q) async {
    lastQuery = q;
    await load(category: selectedCategory, q: lastQuery);
  }
}
