import 'package:flutter/material.dart';
import '../../data/models/article.dart';

class DetailsScreen extends StatelessWidget {
  final Article article;
  const DetailsScreen({required this.article, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final title = article.title;
    return Scaffold(
      appBar: AppBar(
        title: Text('Article'),
        backgroundColor: Colors.indigo[900],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (article.urlToImage != null)
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(article.urlToImage!, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: Colors.grey[300], height: 200)),
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(10)),
                    child: Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700), textAlign: TextAlign.center),
                  ),
                  SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Source: ${article.sourceName ?? "Unknown"}', style: TextStyle(fontSize: 12, color: Colors.grey[700])),
                  ),
                  if (article.author != null) Align(alignment: Alignment.centerLeft, child: Text('Author: ${article.author!}', style: TextStyle(fontSize: 12, color: Colors.grey[700]))),
                  SizedBox(height: 16),
                  Text(article.description ?? article.content ?? '', style: TextStyle(fontSize: 16), textAlign: TextAlign.left),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
