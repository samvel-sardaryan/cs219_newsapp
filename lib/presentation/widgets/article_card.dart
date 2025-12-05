import 'package:flutter/material.dart';
import '../../data/models/article.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  const ArticleCard({required this.article, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      child: Container(
        padding: EdgeInsets.all(10),
        height: 120,
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: article.urlToImage != null
                  ? Image.network(article.urlToImage!, width: 100, height: 100, fit: BoxFit.cover, errorBuilder: (_, __, ___) {
                return _placeholder();
              })
                  : _placeholder(),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (article.sourceName != null)
                    Text(article.sourceName!, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  SizedBox(height: 6),
                  Text(article.title, maxLines: 3, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w600)),
                  Spacer(),
                  if (article.author != null) Text(article.author!, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      width: 100,
      height: 100,
      color: Colors.grey[300],
      child: Icon(Icons.image, size: 36, color: Colors.grey[600]),
    );
  }
}
