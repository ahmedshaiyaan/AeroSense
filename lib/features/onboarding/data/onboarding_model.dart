class OnboardingContent {
  final String image;
  final String title;
  final String subtitle;

  OnboardingContent({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

final onboardingPages = [
  OnboardingContent(
    image: 'assets/images/obs1.png',
    title: 'Welcome',
    subtitle: 'Breathe better with AeroSense\nTrack your lungs, detect early signs of COPD, and improve your health.',
  ),
  OnboardingContent(
    image: 'assets/images/obs2.png',
    title: 'Smart COPD Prediction',
    subtitle: 'AI-Powered Risk Analysis\nAnalyze symptoms and history with machine learning to get early insights.',
  ),
  OnboardingContent(
    image: 'assets/images/obs3.png',
    title: 'Guided Breathing & Prevention',
    subtitle: 'Daily Breathing Exercises\nUse our guided routines to strengthen your lungs and breathe easier.',
  ),
];
