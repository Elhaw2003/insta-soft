import 'package:flutter/material.dart';
import 'package:insta_soft_app/app.dart';
import 'package:insta_soft_app/core/di.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initiateGetIt();
  runApp(const InstaSoftApp());
}

class InstaSoftApp extends StatelessWidget {
  const InstaSoftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const App();
  }
}
