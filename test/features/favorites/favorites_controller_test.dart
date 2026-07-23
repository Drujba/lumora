import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lumora/features/favorites/application/favorite_providers.dart';
import 'package:lumora/features/favorites/application/favorites_controller.dart';

import 'fake_favorite_repository.dart';

void main() {
  late FakeFavoriteRepository fakeRepository;
  late ProviderContainer container;

  setUp(() {
    fakeRepository = FakeFavoriteRepository();
    container = ProviderContainer(
      overrides: [favoriteRepositoryProvider.overrideWithValue(fakeRepository)],
    );
  });

  tearDown(() => container.dispose());

  test('starts with an empty set of favorites', () async {
    final ids = await container.read(favoritesControllerProvider.future);
    expect(ids, isEmpty);
  });

  test('toggle adds then removes a favorite', () async {
    await container.read(favoritesControllerProvider.future);

    await container
        .read(favoritesControllerProvider.notifier)
        .toggle('story-1');
    expect(container.read(favoritesControllerProvider).value, {'story-1'});

    await container
        .read(favoritesControllerProvider.notifier)
        .toggle('story-1');
    expect(container.read(favoritesControllerProvider).value, isEmpty);
  });

  test('reverts the optimistic update when the write fails', () async {
    await container.read(favoritesControllerProvider.future);
    fakeRepository.shouldFail = true;

    await container
        .read(favoritesControllerProvider.notifier)
        .toggle('story-1');

    expect(container.read(favoritesControllerProvider).value, isEmpty);
  });
}
