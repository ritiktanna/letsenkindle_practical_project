import 'package:hive/hive.dart';

import '../core/api_client.dart';
import '../core/hive_config.dart';
import '../models/post_model.dart';

class PostRepository {
  final _box = Hive.box<PostModel>(HiveConfig.postBox);

  Future<void> fetchAndSavePosts() async {
    final posts = await ApiClient.getPosts();
    for (var post in posts) {
      final model = PostModel.fromJson(post);
      _box.put(model.id, model);
    }
  }
}
