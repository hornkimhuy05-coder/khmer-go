import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_routes.dart';
import 'core/theme/app_theme.dart';

// TODO: Implement - Set up providers and routing
class KhmerGoApp extends StatelessWidget {
  const KhmerGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // TODO: Add providers here
      ],
      child: MaterialApp.router(
        title: 'KhmerGo',
        theme: AppTheme.lightTheme,
        routerConfig: AppRoutes.router,
      ),
    );
  }
}
