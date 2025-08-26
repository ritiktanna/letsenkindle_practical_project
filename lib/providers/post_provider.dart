import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../core/hive_config.dart';
import '../models/post_model.dart';
import '../repositories/post_repository.dart';
import '../services/sync_service.dart';

class PostProvider with ChangeNotifier {
  final _box = Hive.box<PostModel>(HiveConfig.postBox);
  bool isLoading = true;
  List<PostModel> get posts =>
      _box.values.where((p) => !p.isDeleted).toList().reversed.toList();

  Future<void> fetchPosts() async {
    isLoading = true;
    notifyListeners();
    await PostRepository().fetchAndSavePosts();
    isLoading = false;
    notifyListeners();
  }

  Future<void> addPost(PostModel post, t) async {
    await _box.put(post.id, post);
    await SyncService.syncPosts();
    notifyListeners();
  }

  Future<void> updatePost(PostModel post) async {
    await _box.put(post.id, post..isSynced = false);
    await SyncService.syncPosts();
    notifyListeners();
  }

  Future<void> deletePost(String id, t) async {
    final post = _box.get(id);
    if (post != null) {
      post.isDeleted = true;
      post.isSynced = false;
      await _box.put(id, post);
      await SyncService.syncPosts();
      notifyListeners();
    }
  }

  void updatePostFromServer(Map<String, dynamic> json) {
    final post = PostModel.fromJson(json);
    _box.put(post.id, post);
    notifyListeners(); // ✅ UI will rebuild
  }

  void updateUi() {
    notifyListeners();
  }
}
