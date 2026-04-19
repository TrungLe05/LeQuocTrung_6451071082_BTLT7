import 'package:btlt10/bai3/controller/post_controller.dart';
import 'package:btlt10/bai3/models/post.dart';
import 'package:flutter/material.dart';

class CreatePostDialog extends StatefulWidget {
  @override
  State<CreatePostDialog> createState() => _CreatePostDialogState();
}

class _CreatePostDialogState extends State<CreatePostDialog> {
  final _formKey = GlobalKey<FormState>();

  final fullNameController = TextEditingController();
  final contentController = TextEditingController();
  final avatarController = TextEditingController();
  final imageController = TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Tạo bài viết"),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // 🔹 Full name
              TextFormField(
                controller: fullNameController,
                decoration: InputDecoration(labelText: "Full Name"),
                validator: (value) => value == null || value.isEmpty
                    ? "Không được bỏ trống"
                    : null,
              ),

              // 🔹 Content
              TextFormField(
                controller: contentController,
                decoration: InputDecoration(labelText: "Content"),
                maxLines: 3,
                validator: (value) => value == null || value.isEmpty
                    ? "Không được bỏ trống"
                    : null,
              ),

              // 🔹 Avatar URL
              TextFormField(
                controller: avatarController,
                decoration: InputDecoration(labelText: "Avatar URL"),
              ),

              // 🔹 Image URL
              TextFormField(
                controller: imageController,
                decoration: InputDecoration(labelText: "Image URL"),
              ),
            ],
          ),
        ),
      ),

      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cancel"),
        ),

        ElevatedButton(
          onPressed: isLoading ? null : _submit,
          child: isLoading
              ? CircularProgressIndicator(color: Colors.white)
              : Text("Post"),
        ),
      ],
    );
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      final controller = PostController();

      final newPost = Post(
        id: "", // backend tự generate
        fullName: fullNameController.text.trim(),
        content: contentController.text.trim(),
        avatar: avatarController.text.isEmpty
            ? "https://i.pravatar.cc/150"
            : avatarController.text.trim(),
        createdAt: DateTime.now(),
      );

      final success = await controller.createPost(newPost);

      if (success) {
        
        Navigator.pop(context, true);
      }
    } catch (e) {
      print(e);
    } finally {
      setState(() => isLoading = false);
    }
  }
}
