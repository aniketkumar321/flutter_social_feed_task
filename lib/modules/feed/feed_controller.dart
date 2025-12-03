import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

import '../../data/models/post_model.dart';
import '../../data/repositories/post_repository.dart';

class FeedController extends GetxController {
  FeedController({required PostRepository repository})
    : _repository = repository;

  final PostRepository _repository;

  final RxList<Post> posts = <Post>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;
  final RxString errorMessage = ''.obs;

  final RxBool isOffline = false.obs;

  int _page = 1;
  bool _hasMore = true;

  StreamSubscription<ConnectivityResult>? _connectivitySubscription;
  ConnectivityResult? _lastConnectivity;

  bool get hasMore => _hasMore;

  @override
  void onInit() {
    super.onInit();
    loadInitial();
    _connectivitySubscription = _repository.connectivityStream.listen((result) {
      if (_lastConnectivity == ConnectivityResult.none &&
          (result == ConnectivityResult.mobile ||
              result == ConnectivityResult.wifi)) {
        loadInitial();
      }
      isOffline.value = result == ConnectivityResult.none;
      _lastConnectivity = result;
    });
  }

  @override
  void onClose() {
    _connectivitySubscription?.cancel();
    super.onClose();
  }

  Future<void> loadInitial() async {
    _page = 1;
    _hasMore = true;
    posts.clear();
    await _load(page: _page, isInitial: true);
  }

  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore) return;
    _page++;
    await _load(page: _page, isInitial: false);
  }

  Future<void> _load({required int page, required bool isInitial}) async {
    if (isInitial) {
      isLoading.value = true;
      errorMessage.value = '';
    } else {
      isLoadingMore.value = true;
    }

    try {
      final newPosts = await _repository.getPosts(page: page);
      if (newPosts.isEmpty) {
        _hasMore = false;
      } else {
        posts.addAll(newPosts);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  void toggleLike(Post post) {
    post.isLiked = !post.isLiked;
    posts.refresh();
  }
}
