import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../models/post_model.dart';

class AppDatabase {
  static const String _dbName = 'social_feed.db';
  static const int _dbVersion = 1;

  static const String tablePosts = 'posts';

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    final docsDir = await getApplicationDocumentsDirectory();
    final path = join(docsDir.path, _dbName);

    return openDatabase(path, version: _dbVersion, onCreate: (db, version) async {
      await db.execute('''
          CREATE TABLE $tablePosts(
            id INTEGER PRIMARY KEY,
            userId INTEGER,
            title TEXT,
            body TEXT,
            userName TEXT,
            isLiked INTEGER,
            commentCount INTEGER
          )
        ''');
    });
  }

  Future<void> cachePosts(List<Post> posts) async {
    final db = await database;
    final batch = db.batch();
    for (final post in posts) {
      batch.insert(
        tablePosts,
        post.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<List<Post>> getCachedPosts() async {
    final db = await database;
    final maps = await db.query(tablePosts, orderBy: 'id ASC');
    return maps
        .map(
          (e) => Post(
            id: e['id'] as int,
            userId: e['userId'] as int,
            title: e['title'] as String? ?? '',
            body: e['body'] as String? ?? '',
            userName: e['userName'] as String?,
            isLiked: (e['isLiked'] as int? ?? 0) == 1,
            commentCount: e['commentCount'] as int? ?? 0,
          ),
        )
        .toList();
  }
}
