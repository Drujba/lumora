import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:lumora/core/services/shared_preferences_provider.dart';
import 'package:lumora/features/auth/application/auth_providers.dart';
import 'package:lumora/features/profile/presentation/profile_screen.dart';
import 'package:lumora/l10n/generated/app_localizations.dart';

import '../auth/fake_auth_repository.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('signing out clears the current session', (tester) async {
    final fakeRepository = FakeAuthRepository();
    await fakeRepository.signInAnonymously();
    SharedPreferences.setMockInitialValues({});
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(fakeRepository),
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ProfileScreen(),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Guest'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Sign Out'), 200);
    await tester.tap(find.text('Sign Out'));
    await tester.pump();

    expect(fakeRepository.currentUser, isNull);
  });
}
