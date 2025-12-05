import '../../data/models/article.dart';
import '../../data/sources/news_api_service.dart';
import '../../data/local/local_cache.dart';

class NewsRepository {
  final NewsApiService api;
  final LocalCache cache;
  NewsRepository({required this.api, required this.cache});

  Future<List<Article>> fetchRemote({String? category, String? q}) async {
    final articles = await api.fetchTopHeadlines(category: category, q: q);
    await cache.saveArticles(articles);
    return articles;
  }

  Future<List<Article>> fetchCached() async {
    return await cache.getArticles();
  }
}
