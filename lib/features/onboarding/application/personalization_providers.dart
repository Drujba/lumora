import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/shared_preferences_provider.dart';
import '../data/personalization_repository_impl.dart';
import '../domain/personalization_profile.dart';
import '../domain/personalization_repository.dart';

final personalizationRepositoryProvider = Provider<PersonalizationRepository>(
  (ref) => PersonalizationRepositoryImpl(ref.watch(sharedPreferencesProvider)),
);

/// The user's onboarding personalization profile, `null` until onboarding
/// completes at least once.
class PersonalizationController extends Notifier<PersonalizationProfile?> {
  @override
  PersonalizationProfile? build() {
    return ref.watch(personalizationRepositoryProvider).get();
  }

  Future<void> save(PersonalizationProfile profile) async {
    await ref.read(personalizationRepositoryProvider).save(profile);
    state = profile;
  }
}

final personalizationControllerProvider =
    NotifierProvider<PersonalizationController, PersonalizationProfile?>(
      PersonalizationController.new,
    );
