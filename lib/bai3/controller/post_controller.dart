import 'package:btlt10/bai3/models/post.dart';
import 'package:btlt10/bai3/services/post_service.dart';

class PostController {
  Future<List<Post>> getAllPosts() async {
    final data = await PostService.getAllPosts();

    return (data as List)
    .map((d) => Post.fromMap(d))
    .toList();
  }

   Future<bool> createPost(Post post) async {
    try {
      await PostService.createPost(post.toJson());
      return true;
    } catch (e) {
      print("Create post error: $e");
      return false;
    }
  }
}
