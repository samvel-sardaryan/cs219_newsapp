import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';
import '../../constants.dart';

class NewsApiService {
  final String apiKey;
  NewsApiService(this.apiKey);

  Future<List<Article>> fetchTopHeadlines({String country = DEFAULT_COUNTRY, String? category, String? q}) async {
    final params = <String, String>{
      'country': country,
      'apiKey': apiKey,
    };
    if (category != null && category.isNotEmpty) params['category'] = category;
    if (q != null && q.isNotEmpty) params['q'] = q;

    final uri = Uri.https('newsapi.org', '/v2/top-headlines', params);
    final res = await http.get(uri);

    if (res.statusCode == 200) {
      final map = jsonDecode(res.body) as Map<String, dynamic>;
      final articles = (map['articles'] as List).map((e) => Article.fromJson(e)).toList();
      return articles;
    } else {
      throw Exception('Network error: ${res.statusCode}');
    }
  }
}
