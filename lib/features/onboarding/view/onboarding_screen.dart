import 'package:aerosense/features/home/view/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../login/view/login_screen.dart';
import '../data/onboarding_model.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _goToLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final onboardingContent = onboardingPages[_currentPage];
    final mediaHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // PageView for onboarding (just to update index)
          PageView.builder(
            controller: _pageController,
            itemCount: onboardingPages.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemBuilder: (context, index) => const SizedBox.shrink(),
          ),

          // Illustration Image
          Positioned(
            top: mediaHeight * 0.1,
            left: 0,
            right: 0,
            child: Image.asset(
              onboardingContent.image,
              width: 220,
              height: 225,
              fit: BoxFit.contain,
            ),
          ),

          // Bottom Curved Section
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(0),
                topRight: Radius.circular(150),
              ),
              child: Container(
                color: const Color(0xFF1764C0),
                width: double.infinity,
                height: mediaHeight * 0.45,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Pagination dots on the left
                    SmoothPageIndicator(
                      controller: _pageController,
                      count: onboardingPages.length,
                      effect: const ExpandingDotsEffect(
                        dotColor: Colors.white24,
                        activeDotColor: Colors.white,
                        dotHeight: 8,
                        dotWidth: 8,
                        spacing: 8,
                      ),
                      onDotClicked: (index) {
                        _pageController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Heading
                    Text(
                      onboardingContent.title,
                      style: GoogleFonts.sora(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFFFCFA),
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Subheading (medium)
                    Text(
                      onboardingContent.subtitle,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFFFFFCFA),
                        height: 1.4,
                      ),
                    ),

                    const Spacer(),

                    // CTA Button
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          if (_currentPage == onboardingPages.length - 1) {
                            _goToLogin(context);
                          } else {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFFCFA),
                          foregroundColor: const Color(0xFF2C3E50),
                          minimumSize: const Size(160, 48), // approx 24x8 proportionally
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          _currentPage == onboardingPages.length - 1
                              ? 'Get Started'
                              : 'Next',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Skip Button
                    Center(
                      child: TextButton(
                        onPressed: () => _goToLogin(context),
                        child: Text(
                          'Skip',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFFFFFCFA),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
