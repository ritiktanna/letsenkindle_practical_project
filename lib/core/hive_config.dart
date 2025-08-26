import 'package:hive_flutter/hive_flutter.dart';

import '../models/post_model.dart';

class HiveConfig {
  static const String postBox = 'posts';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(PostModelAdapter());
    await Hive.openBox<PostModel>(postBox);
  }
}
