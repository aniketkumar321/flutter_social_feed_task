import 'package:get/get.dart';

import '../../data/models/comment_model.dart';
import '../../data/models/post_model.dart';
import '../../data/services/api_service.dart';

class PostDetailController extends GetxController {
  PostDetailController({required ApiService apiService})
    : _apiService = apiService;

  final ApiService _apiService;

  late Post post;

  final RxList<Comment> comments = <Comment>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    post = Get.arguments as Post;
    loadComments();
  }

  Future<void> loadComments() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await _apiService.fetchComments(post.id);
      comments.assignAll(result);
    } catch (e) {
      errorMessage.value =
          'Unable to load comments right now. Please check your connection and try again.';
    } finally {
      isLoading.value = false;
    }
  }

  void addLocalComment(String text) {
    if (text.trim().isEmpty) return;
    final newComment = Comment(
      id: comments.length + 1,
      postId: post.id,
      name: 'You',
      email: 'you@example.com',
      body: text.trim(),
    );
    comments.insert(0, newComment);
  }
}
