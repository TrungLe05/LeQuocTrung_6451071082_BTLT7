import 'package:btlt10/bai3/controller/post_controller.dart';
import 'package:btlt10/bai3/models/post.dart';
import 'package:btlt10/bai3/views/create_post_dialog.dart';
import 'package:flutter/material.dart';

class PostListView extends StatelessWidget {
  const PostListView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PostController();
    return Scaffold(
      appBar: AppBar(
        title: Text('Post List - 6451071082 - Lê Quốc Trung'),
        centerTitle: true,
      ),

      body: FutureBuilder<List<Post>>(
        future: controller.getAllPosts(),
        builder: (builder, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            print(snapshot.error);
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final posts = snapshot.data!;

          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];

              return Card(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🔹 Header (avatar + name + time)
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundImage: NetworkImage(post.avatar),
                          ),
                          SizedBox(width: 10),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  post.fullName,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  post.createdAt.toString(),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),

                      // 🔹 Content
                      Text(post.content, style: TextStyle(fontSize: 14)),

                      SizedBox(height: 10),

                     

                      SizedBox(height: 10),

                      // 🔹 Actions
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(Icons.favorite_border),
                          Icon(Icons.comment_outlined),
                          Icon(Icons.share),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(context: context, builder: (_) => CreatePostDialog());
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
