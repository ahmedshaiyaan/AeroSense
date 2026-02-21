import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:aerosense/features/login/view/login_screen.dart';
import '../../home/view/home_screen.dart';
import '../../onboarding/view/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Post-frame callback ensures context is valid
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkFirstLaunchAndNavigate();
    });
  }

  // Future<void> _checkFirstLaunchAndNavigate() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final isFirstLaunch = prefs.getBool('is_first_launch') ?? true;

  //   await Future.delayed(const Duration(seconds: 2)); // Show splash for 2 seconds

  //   if (!mounted) return; // prevent navigation if widget was disposed

  //   if (isFirstLaunch) {
  //     await prefs.setBool('is_first_launch', false);
  //     Navigator.of(context).pushReplacement(
  //       MaterialPageRoute(builder: (_) => const OnboardingScreen()),
  //     );
  //   } else {
  //     Navigator.of(context).pushReplacement(
  //       MaterialPageRoute(builder: (_) => const HomeScreen()),
  //     );
  //   }
  // }

  Future<void> _checkFirstLaunchAndNavigate() async {
    final prefs = await SharedPreferences.getInstance();

    final isFirstLaunch = prefs.getBool('is_first_launch') ?? true;
    final token = prefs.getString('token');

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // 🔹 First time ever opening app → Onboarding
    if (isFirstLaunch) {
      await prefs.setBool('is_first_launch', false);

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    }
    // 🔹 Not first launch → Check login state
    else {
      if (token != null && token.isNotEmpty) {
        // User already logged in
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      } else {
        // Not logged in
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image(
          image: AssetImage('assets/images/aerosense_logo.png'),
          width: 160,
          height: 160,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
