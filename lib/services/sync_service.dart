import 'package:hive/hive.dart';

import '../core/api_client.dart';
import '../core/hive_config.dart';
import '../core/network_checker.dart';
import '../models/post_model.dart';

class SyncService {
  static Future<void> syncPosts() async {
    if (!await NetworkChecker.hasInternet()) return;

    final box = Hive.box<PostModel>(HiveConfig.postBox);
    for (var post in box.values) {
      try {
        if (post.isDeleted && !post.isSynced) {
          await ApiClient.deletePost(post.id);
          await box.delete(post.id);
        } else if (!post.isSynced) {
          if (post.id.contains('local')) {
            final res = await ApiClient.createPost(post.toJson());
            box.put(res['id'], PostModel.fromJson(res));
            await box.delete(post.id);
          } else {
            await ApiClient.updatePost(post.id, post.toJson());
            post.isSynced = true;
            box.put(post.id, post);
          }
        }
      } catch (e) {
        print(e.toString());
        // handle error -> leave unsynced for retry
      }
    }
  }
}
