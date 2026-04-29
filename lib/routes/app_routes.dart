  import 'package:flutter/material.dart';
  import 'package:memory_map/screens/add_memory/add_memory_screen.dart';
  import 'package:memory_map/screens/auth/login_screen.dart';
  import 'package:memory_map/screens/auth/signup_screen.dart';
  import 'package:memory_map/screens/detail/memory_detail_screen.dart';
  import 'package:memory_map/screens/home/home_screen.dart';
  import 'package:memory_map/screens/map/map_screen.dart';
  import 'package:memory_map/screens/onboarding/onboarding_screen.dart';
  import 'package:memory_map/screens/profile/profile_screen.dart';
  import 'package:memory_map/screens/settings/settings_screen.dart';
  import 'package:memory_map/screens/splash/splash_screen.dart';
  import 'package:memory_map/screens/timeline/timeline_screen.dart';
import 'package:memory_map/widgets/main_navigation_screen.dart';

  class AppRoutes {
    static const String splash = '/';
    static const String onboarding = '/onboarding';
    static const String login = '/login';
    static const String signup = '/signup';
    static const String home = '/home';
    static const String map = '/map';
    static const String timeline = '/timeline';
    static const String profile = '/profile';
    static const String settings = '/settings';
    static const String addMemory = '/add-memory';
    static const String memoryDetail = '/memory-detail';

    static Map<String, WidgetBuilder> get routes => {
          splash: (context) => const SplashScreen(),
          onboarding: (context) => const OnboardingScreen(),
          login: (context) => const LoginScreen(),
          signup: (context) => const SignupScreen(),
          home: (context) => const MainNavigationScreen(),
          map: (context) => const MapScreen(),
          timeline: (context) => const TimelineScreen(),
          profile: (context) => const ProfileScreen(),
          settings: (context) => const SettingsScreen(),
          addMemory: (context) => const AddMemoryScreen(),
          memoryDetail: (context) => const MemoryDetailScreen(),
        };
  }
