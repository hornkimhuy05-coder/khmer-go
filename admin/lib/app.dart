import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_routes.dart';
import 'core/theme/admin_theme.dart';

// TODO: Implement - Admin dashboard app setup
class KhmerGoAdminApp extends StatelessWidget {
  const KhmerGoAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // TODO: Add admin providers here
      ],
      child: MaterialApp.router(
        title: 'KhmerGo Admin',
        theme: AdminTheme.lightTheme,
        routerConfig: AppRoutes.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
