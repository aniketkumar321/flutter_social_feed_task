import 'package:connectivity_plus/connectivity_plus.dart';

import '../db/app_database.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class PostRepository {
  PostRepository({
    required ApiService apiService,
    required AppDatabase database,
  })  : _apiService = apiService,
        _database = database;

  final ApiService _apiService;
  final AppDatabase _database;

  final Connectivity _connectivity = Connectivity();

  final Map<int, String> _userNameCache = {};

  Stream<ConnectivityResult> get connectivityStream =>
      _connectivity.onConnectivityChanged.map((results) => results.first);

  Future<List<Post>> getPosts({
    required int page,
    int limit = 10,
  }) async {
    final start = (page - 1) * limit;
    try {
      final posts = await _apiService.fetchPosts(start: start, limit: limit);
      for (final post in posts) {
        post.commentCount = 5;
      }
      await _attachUserNames(posts);
      await _database.cachePosts(posts);
      return posts;
    } catch (_) {
      if (page == 1) {
        return _database.getCachedPosts();
      }
      rethrow;
    }
  }

  Future<void> _attachUserNames(List<Post> posts) async {
    final userIds = posts.map((e) => e.userId).toSet();
    final missingIds = userIds.where((id) => !_userNameCache.containsKey(id));

    for (final id in missingIds) {
      final user = await _apiService.fetchUser(id);
      _userNameCache[id] = user.name;
    }

    for (final post in posts) {
      post.userName = _userNameCache[post.userId];
    }
  }
}
