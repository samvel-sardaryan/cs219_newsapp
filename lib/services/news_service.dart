import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';
import '../constants.dart';

class NewsService {
  Future<List<Article>> getTopHeadlines() async {
    final uri = Uri.parse(
      "https://newsapi.org/v2/top-headlines?country=us&apiKey=$API_KEY",
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['articles'];

      return list.map((e) => Article.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load news");
    }
  }
}
