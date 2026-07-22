/// Tracks whether the user has completed the onboarding flow at least once.
abstract interface class OnboardingRepository {
  Future<bool> hasCompletedOnboarding();

  Future<void> completeOnboarding();
}
