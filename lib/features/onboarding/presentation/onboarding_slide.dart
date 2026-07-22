import 'package:flutter/material.dart';

/// Static copy for a single onboarding slide.
class OnboardingSlide {
  const OnboardingSlide({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

const List<OnboardingSlide> onboardingSlides = [
  OnboardingSlide(
    icon: Icons.nights_stay_rounded,
    title: 'Drift into better sleep',
    description:
        'AI-crafted bedtime stories, written fresh for you every night.',
  ),
  OnboardingSlide(
    icon: Icons.auto_stories_rounded,
    title: 'Choose your story',
    description:
        'Pick a mood, a theme, a narrator — Lumora writes it just for you.',
  ),
  OnboardingSlide(
    icon: Icons.graphic_eq_rounded,
    title: 'Fall asleep to a soothing voice',
    description: 'Natural narration paired with calming soundscapes.',
  ),
  OnboardingSlide(
    icon: Icons.insights_rounded,
    title: 'Track your rest',
    description: 'Revisit your sleep history and favorite stories anytime.',
  ),
];
