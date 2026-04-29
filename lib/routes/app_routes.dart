import 'package:flutter/material.dart';
import 'package:memory_map/screens/auth/login_screen.dart';
import 'package:memory_map/screens/home/home_screen.dart';
import 'package:memory_map/screens/map/map_screen.dart';
import 'package:memory_map/screens/onboarding/onboarding_screen.dart';
import 'package:memory_map/screens/splash/splash_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => const SplashScreen(),
    '/onboarding': (context) => const OnboardingScreen(),
    '/login': (context) => const LoginScreen(),
    '/home': (context) => const HomeScreen(),
    '/map': (context) => const MapScreen(),
  };
}