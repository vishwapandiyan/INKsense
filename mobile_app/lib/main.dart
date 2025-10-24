import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/logger_config.dart';
import 'features/camera/presentation/pages/camera_page.dart';
import 'features/qr_generator/presentation/pages/qr_generator_page.dart';
import 'features/splash/presentation/pages/splash_page.dart';

void main() {
  // Configure logger
  LoggerConfig.configure();
  
  runApp(
    const ProviderScope(
      child: InkSenseMobileApp(),
    ),
  );
}

class InkSenseMobileApp extends ConsumerWidget {
  const InkSenseMobileApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashPage(),
      routes: {
        '/splash': (context) => const SplashPage(),
        '/qr-generator': (context) => const QRGeneratorPage(),
        '/camera': (context) => const CameraPage(),
      },
    );
  }
}
