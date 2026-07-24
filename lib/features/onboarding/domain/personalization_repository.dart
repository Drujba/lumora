import 'personalization_profile.dart';

abstract interface class PersonalizationRepository {
  PersonalizationProfile? get();

  Future<void> save(PersonalizationProfile profile);
}
