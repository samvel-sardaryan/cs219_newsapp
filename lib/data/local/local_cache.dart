import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../data/models/article.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class LocalCache {
  static const _dbName = 'news_cache.db';
  static const _table = 'articles';
  static const _colId = 'id'; // autoinc
  static const _colJson = 'json';
  static LocalCache? _instance;
  final Database db;

  LocalCache._(this.db);

  static Future<LocalCache> getInstance() async {
    if (_instance != null) return _instance!;
    final docs = await getApplicationDocumentsDirectory();
    final path = join(docs.path, _dbName);
    final db = await openDatabase(path, version: 1, onCreate: (db, v) {
      return db.execute(
        'CREATE TABLE $_table($_colId INTEGER PRIMARY KEY AUTOINCREMENT, $_colJson TEXT NOT NULL)',
      );
    });
    _instance = LocalCache._(db);
    return _instance!;
  }

  Future<void> saveArticles(List<Article> articles) async {
    final batch = db.batch();
    // clear previous
    batch.delete(_table);
    for (var a in articles) {
      batch.insert(_table, {_colJson: a.toRawJson()});
    }
    await batch.commit(noResult: true);
  }

  Future<List<Article>> getArticles() async {
    final rows = await db.query(_table, orderBy: '$_colId DESC');
    return rows.map((r) => Article.fromRawJson(r[_colJson] as String)).toList();
  }

  Future<void> clear() async {
    await db.delete(_table);
  }
}
