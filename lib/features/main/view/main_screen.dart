import 'package:flutter/material.dart';
import 'package:aerosense/features/copd/view/copd_screen.dart';
import 'package:aerosense/features/history/view/view_history_screen.dart';
import 'package:aerosense/features/exercise/view/breathing_exercise_screen.dart';
import 'package:aerosense/features/risks/view/risks_prevention_screen.dart';
import 'package:aerosense/features/home/view/home_screen.dart';
import 'package:aerosense/features/main/view/custom_circular_navbar.dart';

class MainScreen extends StatefulWidget {
  final int initialIndex;

  const MainScreen({
    Key? key,
    required this.initialIndex,
  }) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with TickerProviderStateMixin {
  late int _currentIndex;

  final List<Widget> _pages = const [
    CopdScreen(),              // 0 - Predict
    ViewHistoryScreen(),       // 1 - History
    SizedBox(),                // 2 - Placeholder (Home handled separately)
    BreathingExercisesScreen(),// 3 - Exercise
    RisksPreventionScreen(),   // 4 - Risks
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onTabSelected(int index) {
    if (index == 2) {
      // Center Home Button
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (route) => false,
      );
      return;
    }

    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: IndexedStack(
          key: ValueKey<int>(_currentIndex),
          index: _currentIndex,
          children: _pages,
        ),
      ),
      bottomNavigationBar: CustomCircularNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabSelected,
      ),
    );
  }
}
