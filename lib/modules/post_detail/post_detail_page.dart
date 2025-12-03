import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/post_model.dart';
import 'post_detail_controller.dart';

class PostDetailPage extends StatelessWidget {
  const PostDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final post = Get.arguments as Post;
    print('Post detail data: ${post.toJson()}');
    final controller = Get.find<PostDetailController>();
    final commentController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Hero(
          tag: 'post_${post.id}_title',
          child: Material(
            color: Colors.transparent,
            child: Text(
              post.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              final isLoading = controller.isLoading.value;
              final hasError = controller.errorMessage.isNotEmpty;
              final hasComments = controller.comments.isNotEmpty;

              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        child: Text(
                          (post.userName?.characters.first ?? 'U')
                              .toUpperCase(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            post.userName ?? 'User ${post.userId}',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Post #${post.id}',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.outline,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    post.title,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(post.body, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 24),
                  Text(
                    'Comments',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (isLoading && !hasComments)
                    const Center(child: CircularProgressIndicator())
                  else if (hasError && !hasComments)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Failed to load comments'),
                        const SizedBox(height: 8),
                        Text(
                          controller.errorMessage.value,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        FilledButton(
                          onPressed: controller.loadComments,
                          child: const Text('Retry'),
                        ),
                      ],
                    )
                  else ...[
                    ...controller.comments.map(
                      (c) => Card(
                        child: ListTile(
                          title: Text(c.name),
                          subtitle: Text(c.body),
                        ),
                      ),
                    ),
                    if (isLoading)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                  ],
                ],
              );
            }),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: commentController,
                      decoration: const InputDecoration(
                        hintText: 'Add a comment...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {
                      controller.addLocalComment(commentController.text);
                      commentController.clear();
                    },
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
