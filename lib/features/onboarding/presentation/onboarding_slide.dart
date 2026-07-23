import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';

/// Copy for a single onboarding slide, resolved against the current
/// [AppLocalizations] rather than stored as static const data.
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

List<OnboardingSlide> onboardingSlides(AppLocalizations l10n) => [
  OnboardingSlide(
    icon: Icons.nights_stay_rounded,
    title: l10n.onboardingSlide1Title,
    description: l10n.onboardingSlide1Description,
  ),
  OnboardingSlide(
    icon: Icons.auto_stories_rounded,
    title: l10n.onboardingSlide2Title,
    description: l10n.onboardingSlide2Description,
  ),
  OnboardingSlide(
    icon: Icons.graphic_eq_rounded,
    title: l10n.onboardingSlide3Title,
    description: l10n.onboardingSlide3Description,
  ),
  OnboardingSlide(
    icon: Icons.insights_rounded,
    title: l10n.onboardingSlide4Title,
    description: l10n.onboardingSlide4Description,
  ),
];
