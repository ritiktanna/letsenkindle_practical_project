import 'package:flutter/material.dart';
import 'package:letsenkindle_practical_project/screens/widgets/status_indicator.dart';
import 'package:provider/provider.dart';

import '../../models/post_model.dart';
import '../../providers/post_provider.dart';
import '../post_form_screen.dart';

class PostTile extends StatelessWidget {
  final PostModel post;

  const PostTile({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PostProvider>(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(
          post.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: post.isDeleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              post.body,
              style: TextStyle(
                color: post.isDeleted ? Colors.grey : Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                StatusIndicator(post: post),
                const SizedBox(width: 8),
                if (post.isDeleted)
                  Text(
                    "Marked for deletion",
                    style: TextStyle(color: Colors.red),
                  ),
              ],
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Edit Button (disabled if deleted)
            if (!post.isDeleted)
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PostFormScreen(post: post)),
                ),
              ),
            // Delete Button
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                provider.deletePost(post.id, context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
