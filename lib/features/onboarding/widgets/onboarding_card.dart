import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/onboarding_model.dart';

class OnboardingCard extends StatelessWidget {
  final OnboardingContent content;

  const OnboardingCard({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            content.image,
            height: 225,
            width: 220,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 40),
          Text(
            content.title,
            style: GoogleFonts.sora(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: const Color(0xFFFFFCFA),
              height: 1.0,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            content.subtitle,
            style: GoogleFonts.sora(
              fontSize: 16,
              color: const Color(0xFFFFFCFA),
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
