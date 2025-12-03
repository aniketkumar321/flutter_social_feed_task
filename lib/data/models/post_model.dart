class Post {
  final int id;
  final int userId;
  final String title;
  final String body;
  String? userName;
  bool isLiked;
  int commentCount;

  Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    this.userName,
    this.isLiked = false,
    this.commentCount = 0,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int,
      userId: json['userId'] as int,
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'body': body,
      'userName': userName,
      'isLiked': isLiked ? 1 : 0,
      'commentCount': commentCount,
    };
  }
}
