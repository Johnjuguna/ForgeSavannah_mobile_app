import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app.dart';
import 'core/config/app_config.dart'; //why have this import
import 'core/di/injection.dart';
import 'core/error/app_error_handler.dart';
import 'core/storage/hive_initializer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Register global error handler FIRST — before anything else
  // so any boot error is also caught
  AppErrorHandler.initialize();

  // Portrait only — clinical screens are designed for portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialise AES-encrypted Hive boxes
  await HiveInitializer.init();

  // Runtime config — never hardcoded
  // AppConfig.development() uses 10.0.2.2 (emulator host)
  // AppConfig.production() uses https://forgesavannah.com
  const config = AppConfig.development();

  // Register all dependencies
  await configureDependencies(config: config);

  runApp(const ForgeSavannahApp());
}
