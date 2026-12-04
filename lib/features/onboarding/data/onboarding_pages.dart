import 'package:flutter/painting.dart';

/// Text and photo for one onboarding page.
class OnboardingPageData {
  const OnboardingPageData({
    required this.title,
    required this.subtitle,
    required this.imageAsset,
  });

  final String title;
  final String subtitle;
  final String imageAsset;

  /// The photo, decoded at phone-screen size (3x of 390 points) so it loads
  /// fast and uses little memory. The splash screen preloads it.
  ImageProvider get image =>
      ResizeImage(AssetImage(imageAsset), width: _decodeWidth);

  static const int _decodeWidth = 1170;
}

const List<OnboardingPageData> onboardingPages = [
  OnboardingPageData(
    title: 'Invite your friends',
    subtitle:
        'FeelTok is invite-only. Bring the people you care about with you.',
    imageAsset: 'assets/images/onboarding-image1.jpg',
  ),
  OnboardingPageData(
    title: 'Post how you feel',
    subtitle:
        'Express love, gratitude, apology and more, and track your happy days.',
    imageAsset: 'assets/images/onboarding-image2.jpg',
  ),
  OnboardingPageData(
    title: 'Chat with your friends',
    subtitle: 'Create groups and chat in real time',
    imageAsset: 'assets/images/onboarding-image3.jpg',
  ),
];
