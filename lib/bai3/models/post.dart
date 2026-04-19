class Post {
  final String id;
  final String fullName;
  final String content;
  final String avatar;
  final DateTime createdAt;

  Post({
    required this.id,
    required this.fullName,
    required this.content,
    required this.avatar,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {"fullName": fullName, "content": content, "avatar": avatar};
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'fullName': fullName,
      'content': content,
      'avatar': avatar,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  factory Post.fromMap(Map<String, dynamic> map) {
    return Post(
      id: map['id'] as String,
      fullName: map['fullName'] as String,
      content: map['content'] as String,
      avatar: map['avatar'] as String,
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
