import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/hive_config.dart';
import 'providers/post_provider.dart';
import 'screens/home_screen.dart';
import 'services/connectivity_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveConfig.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => PostProvider()..fetchPosts(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    ConnectivityService.startListening(context);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}
