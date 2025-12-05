import 'package:flutter/material.dart';
import '../models/article.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const ArticleCard({super.key, required this.article, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: article.imageUrl != null
          ? Image.network(article.imageUrl!, width: 60, fit: BoxFit.cover)
          : const Icon(Icons.image),
      title: Text(article.title),
      subtitle: Text(
        article.description ?? "",
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
