import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:insta_soft_app/app.dart';
import 'package:insta_soft_app/core/di.dart';
import 'package:insta_soft_app/core/helper/cache/secure_storage_caching.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initiateGetIt();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final isLoggedIn = await sl<SecureStorageCaching>().isLoggedIn();
  runApp(App(isLoggedIn: isLoggedIn));
}
