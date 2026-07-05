import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/app_initializer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    debugPrint("Initializing application...");

    await AppInitializer.init();

    debugPrint("Application initialized successfully.");
  } catch (e, stackTrace) {
    debugPrint("Initialization failed: $e");
    debugPrintStack(stackTrace: stackTrace);
  }

  runApp(
    const ProviderScope(
      child: FindBackApp(),
    ),
  );
}