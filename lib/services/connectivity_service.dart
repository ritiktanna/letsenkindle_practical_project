import 'package:flutter/cupertino.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:letsenkindle_practical_project/providers/post_provider.dart';
import 'package:provider/provider.dart';

import 'sync_service.dart';

class ConnectivityService {
  static void startListening(BuildContext context) {
    final data = InternetConnection();
    data.onStatusChange.listen((status) async {
      if (status == InternetStatus.connected) {
        // Device connected to the internet → Sync posts
        await SyncService.syncPosts();
        Provider.of<PostProvider>(context, listen: false).updateUi();
      } else {
        // Device disconnected → Optionally handle offline state
        print("🔴 No internet connection");
      }
    });
  }
}
