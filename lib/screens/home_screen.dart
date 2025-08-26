import 'package:flutter/material.dart';
import 'package:letsenkindle_practical_project/screens/post_form_screen.dart';
import 'package:letsenkindle_practical_project/screens/widgets/post_tile.dart';
import 'package:provider/provider.dart';

import '../providers/post_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Offline Posts')),
      body: Consumer<PostProvider>(
        builder: (context, value, child) => value.isLoading
            ? Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: value.fetchPosts,
                child: ListView.builder(
                  itemCount: value.posts.length,
                  itemBuilder: (context, index) {
                    final post = value.posts[index];
                    return PostTile(post: post);
                  },
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PostFormScreen()),
        ),
        child: Icon(Icons.add),
      ),
    );
  }
}
