import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:memory_map/constants/app_theme.dart';
import 'package:memory_map/providers/auth_provider.dart';
import 'package:memory_map/providers/memory_provider.dart';
import 'package:memory_map/providers/map_provider.dart';
import 'package:memory_map/providers/profile_provider.dart';
import 'package:memory_map/routes/app_routes.dart';

/// Root widget — wraps the app with providers and theming.
/// Kept separate from main.dart so it can be reused in tests.
class MemoryMapApp extends StatelessWidget {
  const MemoryMapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => MemoryProvider()),
        ChangeNotifierProvider(create: (_) => MapProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MemoryMap',
        theme: AppTheme.lightTheme,
        initialRoute: AppRoutes.splash,
        routes: AppRoutes.routes,
      ),
    );
  }
}
