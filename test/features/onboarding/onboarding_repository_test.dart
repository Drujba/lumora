import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:lumora/features/onboarding/data/onboarding_repository_impl.dart';

void main() {
  group('OnboardingRepositoryImpl', () {
    test('reports onboarding as not completed by default', () async {
      SharedPreferences.setMockInitialValues({});
      final repository = OnboardingRepositoryImpl(
        await SharedPreferences.getInstance(),
      );

      expect(await repository.hasCompletedOnboarding(), isFalse);
    });

    test('persists completion across repository instances', () async {
      SharedPreferences.setMockInitialValues({});
      final preferences = await SharedPreferences.getInstance();

      await OnboardingRepositoryImpl(preferences).completeOnboarding();

      final reloaded = OnboardingRepositoryImpl(
        await SharedPreferences.getInstance(),
      );
      expect(await reloaded.hasCompletedOnboarding(), isTrue);
    });
  });
}
