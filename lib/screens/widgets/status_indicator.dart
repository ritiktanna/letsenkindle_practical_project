import 'package:flutter/material.dart';

import '../../models/post_model.dart';

class StatusIndicator extends StatelessWidget {
  final PostModel post;

  const StatusIndicator({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;

    if (post.isDeleted && !post.isSynced) {
      color = Colors.red;
      text = "Pending Delete";
    } else if (!post.isSynced) {
      color = Colors.orange;
      text = "Pending Sync";
    } else {
      color = Colors.green;
      text = "Synced";
    }

    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
