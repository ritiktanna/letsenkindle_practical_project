import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../models/post_model.dart';
import '../providers/post_provider.dart';

class PostFormScreen extends StatefulWidget {
  final PostModel? post; // null => Add, not null => Edit

  const PostFormScreen({super.key, this.post});

  @override
  State<PostFormScreen> createState() => _PostFormScreenState();
}

class _PostFormScreenState extends State<PostFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.post != null) {
      _titleController.text = widget.post!.title;
      _bodyController.text = widget.post!.body;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _savePost() {
    if (!_formKey.currentState!.validate()) return;

    final provider = Provider.of<PostProvider>(context, listen: false);
    final isEdit = widget.post != null;

    if (isEdit) {
      // Update Post
      final updatedPost = widget.post!.copyWith(
        title: _titleController.text.trim(),
        body: _bodyController.text.trim(),
        isSynced: false, // mark as pending sync
      );
      provider.updatePost(updatedPost);
    } else {
      // Add new post
      final newPost = PostModel(
        id: 'local_${const Uuid().v4()}',
        title: _titleController.text.trim(),
        body: _bodyController.text.trim(),
        isSynced: false,
      );
      provider.addPost(newPost, context);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.post != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? "Edit Post" : "Add Post")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: "Title"),
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter title" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _bodyController,
                decoration: InputDecoration(labelText: "Body"),
                minLines: 3,
                maxLines: 5,
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter body" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _savePost,
                child: Text(isEdit ? "Update" : "Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension PostCopy on PostModel {
  PostModel copyWith({
    String? title,
    String? body,
    bool? isSynced,
    bool? isDeleted,
  }) {
    return PostModel(
      id: id,
      title: title ?? this.title,
      body: body ?? this.body,
      isSynced: isSynced ?? this.isSynced,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }
}
