import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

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

    await tester.pumpWidget(
      ProviderScope(
        overrides: [authRepositoryProvider.overrideWithValue(fakeRepository)],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ProfileScreen(),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Guest'), findsOneWidget);

    await tester.tap(find.text('Sign Out'));
    await tester.pump();

    expect(fakeRepository.currentUser, isNull);
  });
}
