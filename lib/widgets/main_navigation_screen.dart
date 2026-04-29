import 'package:flutter/material.dart';
import 'package:memory_map/screens/home/home_screen.dart';
import 'package:memory_map/screens/map/map_screen.dart';
import 'package:memory_map/screens/profile/profile_screen.dart';
import 'package:memory_map/screens/timeline/timeline_screen.dart';
import 'package:memory_map/widgets/bottom_nav_bar.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState
    extends State<MainNavigationScreen> {

  int currentIndex = 0;

  final List<Widget> pages = [
    const HomeScreen(),
    const MapScreen(),
    const TimelineScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
    onWillPop: () async {

      if (currentIndex != 0) {
        setState(() {
          currentIndex = 0;
        });
        return false;
      }

      return true;
    },
      child: Scaffold(
        backgroundColor: const Color(0xFFFAF7F2),

        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 450),

          transitionBuilder: (child, animation) {

            final slideAnimation = Tween<Offset>(
              begin: const Offset(0.12, 0),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              ),
            );

            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: slideAnimation,
                child: child,
              ),
            );
          },

          child: IndexedStack(
            key: ValueKey(currentIndex),
            index: currentIndex,
            children: pages,
          ),
        ),

        bottomNavigationBar: BottomNavBar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}