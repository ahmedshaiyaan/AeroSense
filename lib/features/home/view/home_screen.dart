// import 'package:aerosense/features/copd/view/copd_screen.dart';
import 'package:aerosense/chatbot/view/chat_overlay.dart';

// import 'package:aerosense/features/history/view/view_history_screen.dart';
import 'package:aerosense/features/login/view/login_screen.dart';
// import 'package:aerosense/features/risks/view/risks_prevention_screen.dart';
import 'package:aerosense/features/settings/view/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:aerosense/features/main/view/main_screen.dart';
import 'package:aerosense/services/auth_services.dart';
import 'dart:async';
import 'package:aerosense/constants/breathing_constant.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _firstName = "";
  String _lastPrediction = "";
  String _lastPredictionDate = "";
  bool _isLoadingPrediction = true;
  List<dynamic> _healthTips = [];
  bool _isLoadingTips = true;
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;
  int _completedExercises = 0;
  int _totalExercises = totalBreathingExercises;

  @override
  void initState() {
    super.initState();
    _loadProfile();
    _loadLatestPrediction();
    _loadHealthTips();
    _loadBreathingProgress();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final profile = await AuthService.getProfile();

    if (profile != null) {
      final fullName = profile["full_name"] ?? "";
      final firstName = fullName.split(" ").first;

      setState(() {
        _firstName = firstName;
      });
    }
  }

  Future<void> _loadLatestPrediction() async {
    try {
      final result = await AuthService.getLatestPrediction();

      if (result != null) {
        setState(() {
          _lastPrediction = result["prediction_label"] ?? "";
          _lastPredictionDate = result["created_at"] ?? "";
          _isLoadingPrediction = false;
        });
      } else {
        setState(() {
          _isLoadingPrediction = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoadingPrediction = false;
      });
    }
  }

  Future<void> _loadHealthTips() async {
    try {
      final tips = await AuthService.getHealthTips();

      setState(() {
        _healthTips = tips;
        _isLoadingTips = false;
      });

      _startAutoSlide(); // Start auto sliding
    } catch (e) {
      setState(() {
        _isLoadingTips = false;
      });
    }
  }

  void _startAutoSlide() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_healthTips.isEmpty) return;

      int nextPage = _currentPage + 1;

      if (nextPage >= _healthTips.length) {
        nextPage = 0;
      }

      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  Future<void> _loadBreathingProgress() async {
    int completed = await AuthService.getBreathingProgress();

    setState(() {
      _completedExercises = completed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 160,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0B3E99), // Updated profile container color
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(50),
                      bottomRight: Radius.circular(50),
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 20,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      /// PROFILE ICON (no navigation for now)
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                          );
                        },
                        child: const CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.person, color: Color(0xFF0B3E99)),
                        ),
                      ),

                      /// USER NAME (NO TAP)
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              _firstName.isEmpty ? "Hi" : "Hi, $_firstName",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// SETTINGS ICON (ONLY THIS NAVIGATES)
                      IconButton(
                        icon: const Icon(Icons.settings, color: Colors.white),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SettingsScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: -20,
                  left: 40,
                  right: 40,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.search, color: Colors.grey),
                        SizedBox(width: 10),
                        Text('Search...', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 60),

            // Info Cards
            SizedBox(
              height: 140,
              child: _isLoadingTips
                  ? const Center(child: CircularProgressIndicator())
                  : PageView.builder(
                      controller: _pageController,
                      itemCount: _healthTips.length,
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        final tip = _healthTips[index];

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(69, 239, 239, 238),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tip["title"] ?? "",
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2C3E50),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                tip["description"] ?? "",
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF2C3E50),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),

            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _healthTips.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 10 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? const Color(0xFF0B3E99)
                        : Colors.black26,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Functional Modules
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _animatedFeatureCard(
                    context,
                    icon: Icons.analytics,
                    title: "Predict\nCOPD Risk",
                    color: Color(0xFF0B3E99),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const MainScreen(initialIndex: 0),
                        ),
                      );
                      _loadLatestPrediction();
                    },
                  ),
                  _animatedFeatureCard(
                    context,
                    icon: Icons.history,
                    title: "View\nHistory",
                    color: Color(0xFF1B86E6),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const MainScreen(initialIndex: 1),
                        ),
                      );
                    },
                  ),
                  _animatedFeatureCard(
                    context,
                    icon: Icons.air,
                    title: "Breathing\nExercises",
                    color: Color(0xFF1B86E6),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const MainScreen(initialIndex: 3),
                        ),
                      );
                      _loadBreathingProgress();
                    },
                  ),
                  _animatedFeatureCard(
                    context,
                    icon: Icons.menu_book,
                    title: "Risks and\nPreventions",
                    color: Color(0xFF0B3E99),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const MainScreen(initialIndex: 4),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Summary Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: _summaryCard(
                      title: "Last Prediction",
                      value: _isLoadingPrediction
                          ? "Loading..."
                          : (_lastPrediction.isEmpty
                                ? "No Data"
                                : _lastPrediction),
                      subtitle: _isLoadingPrediction
                          ? ""
                          : (_lastPredictionDate.isEmpty
                                ? ""
                                : "Last checked on:\n${_lastPredictionDate.split("T").first}"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _summaryCard(
                      title: "Breathing Goal",
                      value:
                          "Daily Progress:\n${((_completedExercises / _totalExercises) * 100).toStringAsFixed(0)}%",
                      subtitle: "Goal Reached",
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),

      // Chatbot Button
      floatingActionButton: GestureDetector(
        onTap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            barrierColor: Colors.black.withOpacity(0.3),
            builder: (_) => ChatOverlay(firstName: _firstName),
          );
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Container(
            width: 60,
            height: 60,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF0B3E99),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: const Icon(Icons.chat, color: Colors.white),
          ),
        ),
      ),
    );
  }

  static Widget _infoCard(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Color(0xFFFFFCFA),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Color(0xFF2C3E50),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  static Widget _animatedFeatureCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required Color color,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: MediaQuery.of(context).size.width / 2 - 24,
      height: 90,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _summaryCard({
    required String title,
    required String value,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      height: 120,
      decoration: BoxDecoration(
        color: Color(0xFFF2F2F2), // Static card color updated
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 6),
          Column(
            children: [
              Text(
                value,
                style: const TextStyle(fontSize: 13, color: Color(0xFF2C3E50)),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: Color(0xFF2C3E50)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
