import 'package:meenakshitrading/main/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../shared/globals.dart';
import '../shared/theme/app_constants.dart';
import '../shared/theme/app_theme.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(
      appThemeProvider,
    ); // Assuming you have a theme provider in Riverpod

    return MaterialApp.router(
      scaffoldMessengerKey: snackbarKey,
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, // Light theme for the app
      darkTheme: AppTheme.darkTheme, // Dark theme for the app
      themeMode: themeMode, // Dynamically choose theme mode
      routerDelegate: AppRouter.router.routerDelegate,
      routeInformationParser: AppRouter.router.routeInformationParser,
      routeInformationProvider: AppRouter.router.routeInformationProvider,
    );
  }
}
